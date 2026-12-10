#include "window_backdrop_channel.h"

#include <dwmapi.h>
#include <flutter/standard_method_codec.h>

#include <string>

namespace {

// Named here because Windows SDKs older than 10.0.22621 lack them.
constexpr DWORD kUseImmersiveDarkMode = 20;
constexpr DWORD kSystemBackdropType = 38;
constexpr int kBackdropNone = 1;
constexpr int kBackdropMica = 2;
constexpr int kBackdropFrosted = 3;

// The backdrop materials arrived with Windows 11 22H2.
bool BackdropSupported() {
  using RtlGetVersionFn = LONG(WINAPI*)(OSVERSIONINFOEXW*);
  HMODULE ntdll = GetModuleHandleW(L"ntdll.dll");
  if (!ntdll) return false;
  auto rtl_get_version = reinterpret_cast<RtlGetVersionFn>(
      GetProcAddress(ntdll, "RtlGetVersion"));
  if (!rtl_get_version) return false;
  OSVERSIONINFOEXW info{};
  info.dwOSVersionInfoSize = sizeof(info);
  if (rtl_get_version(&info) != 0) return false;
  return info.dwBuildNumber >= 22621;
}

}  // namespace

WindowBackdropChannel::WindowBackdropChannel(
    flutter::BinaryMessenger* messenger, HWND window)
    : window_(window) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "com.barnabas.absorb/window_backdrop",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    HandleCall(call, std::move(result));
  });
}

void WindowBackdropChannel::HandleCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (call.method_name() == "isSupported") {
    result->Success(flutter::EncodableValue(BackdropSupported()));
    return;
  }
  if (call.method_name() != "set") {
    result->NotImplemented();
    return;
  }
  const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
  if (!args) {
    result->Error("window_backdrop", "set needs a style and a theme");
    return;
  }
  std::string style = "solid";
  auto style_it = args->find(flutter::EncodableValue("style"));
  if (style_it != args->end()) {
    if (const auto* value = std::get_if<std::string>(&style_it->second)) {
      style = *value;
    }
  }
  auto dark_it = args->find(flutter::EncodableValue("dark"));
  if (dark_it != args->end()) {
    if (const auto* value = std::get_if<bool>(&dark_it->second)) {
      dark_ = *value;
    }
  }
  backdrop_ = style == "mica"
                  ? kBackdropMica
                  : style == "frosted" ? kBackdropFrosted : kBackdropNone;
  chosen_ = true;
  result->Success(flutter::EncodableValue(Apply()));
}

bool WindowBackdropChannel::Reapply() {
  if (!chosen_) return false;
  Apply();
  return true;
}

bool WindowBackdropChannel::MaterialOn() const {
  return chosen_ && backdrop_ != kBackdropNone && BackdropSupported();
}

// True when the window shows what was asked for.
bool WindowBackdropChannel::Apply() {
  if (!window_) return false;
  BOOL dark = dark_ ? TRUE : FALSE;
  DwmSetWindowAttribute(window_, kUseImmersiveDarkMode, &dark, sizeof(dark));

  bool shown = backdrop_ == kBackdropNone;
  if (BackdropSupported()) {
    // The material only reaches the inside of the window once the frame is
    // stretched over all of it.
    MARGINS margins = {0, 0, 0, 0};
    if (backdrop_ != kBackdropNone) margins = {-1, -1, -1, -1};
    HRESULT extended = DwmExtendFrameIntoClientArea(window_, &margins);
    int backdrop = backdrop_;
    HRESULT set = DwmSetWindowAttribute(window_, kSystemBackdropType,
                                        &backdrop, sizeof(backdrop));
    shown = SUCCEEDED(extended) && SUCCEEDED(set);
  }

  // The title bar keeps its old colors until the frame is redrawn.
  SetWindowPos(window_, nullptr, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOACTIVATE |
                   SWP_FRAMECHANGED);
  return shown;
}
