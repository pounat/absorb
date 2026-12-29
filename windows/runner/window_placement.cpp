#include "window_placement.h"

namespace {

#ifdef ABSORB_DEV
constexpr wchar_t kRegistryKey[] = L"Software\\Barnabas\\Absorb Dev";
#else
constexpr wchar_t kRegistryKey[] = L"Software\\Barnabas\\Absorb";
#endif
constexpr wchar_t kRegistryValue[] = L"WindowPlacement";

bool holding = false;
WINDOWPLACEMENT held = {};

}  // namespace

bool LoadWindowPlacement(WINDOWPLACEMENT* placement) {
  WINDOWPLACEMENT saved = {};
  DWORD size = sizeof(saved);
  DWORD type = 0;
  const LSTATUS status =
      RegGetValueW(HKEY_CURRENT_USER, kRegistryKey, kRegistryValue,
                   RRF_RT_REG_BINARY, &type, &saved, &size);
  if (status != ERROR_SUCCESS || size != sizeof(saved) ||
      saved.length != sizeof(saved)) {
    return false;
  }
  // A monitor that has since been unplugged would leave the window out of
  // reach, so the default spot is used instead.
  if (MonitorFromRect(&saved.rcNormalPosition, MONITOR_DEFAULTTONULL) ==
      nullptr) {
    return false;
  }
  *placement = saved;
  return true;
}

bool ReadWindowPlacement(HWND window, WINDOWPLACEMENT* out) {
  WINDOWPLACEMENT placement = {};
  placement.length = sizeof(placement);
  if (!GetWindowPlacement(window, &placement)) {
    return false;
  }
  // A window snapped to half the screen, or stretched to the top and bottom
  // edges, still reports the size it had before that as its normal one, and
  // would come back at that size. So what is saved for a window that is not
  // maximized or minimized is where it really is. The placement is in
  // workspace coordinates, which start at the monitor's work area.
  RECT actual;
  MONITORINFO monitor = {};
  monitor.cbSize = sizeof(monitor);
  if (placement.showCmd == SW_SHOWNORMAL && GetWindowRect(window, &actual) &&
      GetMonitorInfoW(MonitorFromWindow(window, MONITOR_DEFAULTTONEAREST),
                      &monitor)) {
    OffsetRect(&actual, monitor.rcMonitor.left - monitor.rcWork.left,
               monitor.rcMonitor.top - monitor.rcWork.top);
    placement.rcNormalPosition = actual;
  }
  *out = placement;
  return true;
}

void HoldWindowPlacement(const WINDOWPLACEMENT* placement) {
  holding = placement != nullptr;
  if (placement) held = *placement;
}

void SaveWindowPlacement(HWND window) {
  WINDOWPLACEMENT placement = {};
  if (holding) {
    placement = held;
  } else if (!ReadWindowPlacement(window, &placement)) {
    return;
  }
  HKEY key = nullptr;
  if (RegCreateKeyExW(HKEY_CURRENT_USER, kRegistryKey, 0, nullptr, 0,
                      KEY_SET_VALUE, nullptr, &key, nullptr) != ERROR_SUCCESS) {
    return;
  }
  RegSetValueExW(key, kRegistryValue, 0, REG_BINARY,
                 reinterpret_cast<const BYTE*>(&placement), sizeof(placement));
  RegCloseKey(key);
}
