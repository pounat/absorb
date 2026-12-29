#include "startup_channel.h"

#include <flutter/standard_method_codec.h>
#include <windows.h>

#include <string>

namespace {

#ifdef ABSORB_DEV
constexpr wchar_t kEntry[] = L"Absorb Dev";
#else
constexpr wchar_t kEntry[] = L"Absorb";
#endif
constexpr wchar_t kRunKey[] =
    L"Software\\Microsoft\\Windows\\CurrentVersion\\Run";
// Where Windows keeps an entry the user switched off in Task Manager or in
// Settings. The entry stays in the Run list and is skipped at sign-in.
constexpr wchar_t kApprovedKey[] =
    L"Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\StartupApproved\\Run";

std::wstring OwnCommand() {
  std::wstring path(MAX_PATH, L'\0');
  for (;;) {
    const DWORD length = GetModuleFileNameW(
        nullptr, path.data(), static_cast<DWORD>(path.size()));
    if (length == 0) return L"";
    if (length < path.size()) {
      path.resize(length);
      break;
    }
    if (path.size() >= 32768) return L"";
    path.resize(path.size() * 2);
  }
  return L"\"" + path + L"\"";
}

bool ReadEntry(std::wstring* out) {
  DWORD bytes = 0;
  if (RegGetValueW(HKEY_CURRENT_USER, kRunKey, kEntry, RRF_RT_REG_SZ, nullptr,
                   nullptr, &bytes) != ERROR_SUCCESS ||
      bytes < sizeof(wchar_t)) {
    return false;
  }
  std::wstring value(bytes / sizeof(wchar_t), L'\0');
  if (RegGetValueW(HKEY_CURRENT_USER, kRunKey, kEntry, RRF_RT_REG_SZ, nullptr,
                   value.data(), &bytes) != ERROR_SUCCESS) {
    return false;
  }
  value.resize(bytes / sizeof(wchar_t));
  while (!value.empty() && value.back() == L'\0') value.pop_back();
  *out = value;
  return true;
}

// Windows marks a switched off entry with an odd first byte.
bool SwitchedOffInWindows() {
  BYTE state[12] = {};
  DWORD bytes = sizeof(state);
  if (RegGetValueW(HKEY_CURRENT_USER, kApprovedKey, kEntry, RRF_RT_REG_BINARY,
                   nullptr, state, &bytes) != ERROR_SUCCESS ||
      bytes == 0) {
    return false;
  }
  return (state[0] & 1) != 0;
}

bool IsOn() {
  const std::wstring own = OwnCommand();
  std::wstring entry;
  if (own.empty() || !ReadEntry(&entry)) return false;
  // An entry left by a copy of the app in another folder opens that copy.
  if (CompareStringOrdinal(entry.c_str(), -1, own.c_str(), -1, TRUE) !=
      CSTR_EQUAL) {
    return false;
  }
  return !SwitchedOffInWindows();
}

bool TurnOn() {
  const std::wstring own = OwnCommand();
  if (own.empty()) return false;
  HKEY key = nullptr;
  if (RegCreateKeyExW(HKEY_CURRENT_USER, kRunKey, 0, nullptr, 0, KEY_SET_VALUE,
                      nullptr, &key, nullptr) != ERROR_SUCCESS) {
    return false;
  }
  const LSTATUS status = RegSetValueExW(
      key, kEntry, 0, REG_SZ, reinterpret_cast<const BYTE*>(own.c_str()),
      static_cast<DWORD>((own.size() + 1) * sizeof(wchar_t)));
  RegCloseKey(key);
  if (status != ERROR_SUCCESS) return false;
  // Asking for it here undoes having switched it off in Windows.
  const LSTATUS cleared =
      RegDeleteKeyValueW(HKEY_CURRENT_USER, kApprovedKey, kEntry);
  return cleared == ERROR_SUCCESS || cleared == ERROR_FILE_NOT_FOUND ||
         cleared == ERROR_PATH_NOT_FOUND;
}

bool TurnOff() {
  const LSTATUS status = RegDeleteKeyValueW(HKEY_CURRENT_USER, kRunKey, kEntry);
  if (status != ERROR_SUCCESS && status != ERROR_FILE_NOT_FOUND &&
      status != ERROR_PATH_NOT_FOUND) {
    return false;
  }
  RegDeleteKeyValueW(HKEY_CURRENT_USER, kApprovedKey, kEntry);
  return true;
}

}  // namespace

StartupChannel::StartupChannel(flutter::BinaryMessenger* messenger) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "com.barnabas.absorb/startup",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    HandleCall(call, std::move(result));
  });
}

void StartupChannel::HandleCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (call.method_name() == "isOn") {
    result->Success(flutter::EncodableValue(IsOn()));
    return;
  }
  if (call.method_name() != "set") {
    result->NotImplemented();
    return;
  }
  const auto* on = std::get_if<bool>(call.arguments());
  if (!on) {
    result->Error("startup", "set needs true or false");
    return;
  }
  if (!(*on ? TurnOn() : TurnOff())) {
    result->Error("startup", "Windows refused the change");
    return;
  }
  result->Success(flutter::EncodableValue(IsOn()));
}
