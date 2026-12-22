#include "mini_window_channel.h"

#include <flutter/standard_method_codec.h>

#include <cmath>

#include "window_placement.h"

namespace {

constexpr LONG_PTR kResizeStyles = WS_THICKFRAME | WS_MAXIMIZEBOX;

double NumberArg(const flutter::EncodableMap& args, const char* name,
                 double fallback) {
  auto it = args.find(flutter::EncodableValue(name));
  if (it == args.end()) return fallback;
  if (const auto* value = std::get_if<double>(&it->second)) return *value;
  if (const auto* value = std::get_if<int32_t>(&it->second)) return *value;
  return fallback;
}

}  // namespace

MiniWindowChannel::MiniWindowChannel(flutter::BinaryMessenger* messenger,
                                     HWND window,
                                     std::function<void()> restyled)
    : window_(window), restyled_(std::move(restyled)) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "com.barnabas.absorb/mini_window",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    HandleCall(call, std::move(result));
  });
}

void MiniWindowChannel::HandleCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (call.method_name() == "enter") {
    const auto* args = std::get_if<flutter::EncodableMap>(call.arguments());
    if (!args) {
      result->Error("mini_window", "enter needs a width and a height");
      return;
    }
    const double width = NumberArg(*args, "width", 300);
    const double height = NumberArg(*args, "height", 424);
    result->Success(flutter::EncodableValue(Enter(width, height)));
    return;
  }
  if (call.method_name() == "exit") {
    result->Success(flutter::EncodableValue(Exit()));
    return;
  }
  result->NotImplemented();
}

SIZE MiniWindowChannel::SizeForDpi(UINT dpi) const {
  const double scale = dpi / 96.0;
  RECT frame = {0, 0, static_cast<LONG>(std::lround(width_ * scale)),
                static_cast<LONG>(std::lround(height_ * scale))};
  AdjustWindowRectExForDpi(
      &frame, static_cast<DWORD>(GetWindowLongPtr(window_, GWL_STYLE)), FALSE,
      static_cast<DWORD>(GetWindowLongPtr(window_, GWL_EXSTYLE)), dpi);
  return {frame.right - frame.left, frame.bottom - frame.top};
}

std::optional<LRESULT> MiniWindowChannel::HandleMessage(HWND window,
                                                        UINT message,
                                                        WPARAM wparam,
                                                        LPARAM lparam) {
  if (!active_ || window != window_) return std::nullopt;
  switch (message) {
    case WM_DPICHANGED:
      // Moved to a screen with another scale: the same size there.
      size_ = SizeForDpi(HIWORD(wparam));
      break;
    case WM_GETMINMAXINFO: {
      auto* info = reinterpret_cast<MINMAXINFO*>(lparam);
      info->ptMinTrackSize = {size_.cx, size_.cy};
      info->ptMaxTrackSize = {size_.cx, size_.cy};
      return 0;
    }
    case WM_WINDOWPOSCHANGING: {
      auto* pos = reinterpret_cast<WINDOWPOS*>(lparam);
      const bool minimized = IsIconic(window) || pos->x <= -32000;
      if (!minimized && !(pos->flags & SWP_NOSIZE)) {
        pos->cx = size_.cx;
        pos->cy = size_.cy;
      }
      break;
    }
  }
  return std::nullopt;
}

bool MiniWindowChannel::Enter(double width, double height) {
  if (!window_) return false;
  if (active_) return true;
  if (!ReadWindowPlacement(window_, &full_placement_)) return false;
  HoldWindowPlacement(&full_placement_);
  width_ = width;
  height_ = height;

  const LONG_PTR style = GetWindowLongPtr(window_, GWL_STYLE) & ~kResizeStyles;
  SetWindowLongPtr(window_, GWL_STYLE, style);

  const UINT dpi = GetDpiForWindow(window_);
  const double scale = dpi / 96.0;
  size_ = SizeForDpi(dpi);
  const int window_width = size_.cx;
  const int window_height = size_.cy;

  // The bottom right corner of the screen the window is on, unless it was
  // moved somewhere else last time and that place is still on a screen.
  MONITORINFO monitor = {};
  monitor.cbSize = sizeof(monitor);
  GetMonitorInfoW(MonitorFromWindow(window_, MONITOR_DEFAULTTONEAREST),
                  &monitor);
  const int margin = static_cast<int>(std::lround(24 * scale));
  int x = monitor.rcWork.right - window_width - margin;
  int y = monitor.rcWork.bottom - window_height - margin;
  if (has_spot_) {
    RECT last = {spot_.x, spot_.y, spot_.x + window_width,
                 spot_.y + window_height};
    if (MonitorFromRect(&last, MONITOR_DEFAULTTONULL) != nullptr) {
      x = spot_.x;
      y = spot_.y;
    }
  }

  // A maximized window cannot be given a size, and one snapped to a side
  // goes back to the size it had before that as soon as it is dragged. Giving
  // the window a plain placement takes it out of both. Placements count from
  // the corner of the screen's work area.
  WINDOWPLACEMENT plain = {};
  plain.length = sizeof(plain);
  plain.showCmd = SW_SHOWNORMAL;
  plain.rcNormalPosition = {x, y, x + window_width, y + window_height};
  MONITORINFO target = {};
  target.cbSize = sizeof(target);
  if (GetMonitorInfoW(
          MonitorFromRect(&plain.rcNormalPosition, MONITOR_DEFAULTTONEAREST),
          &target)) {
    OffsetRect(&plain.rcNormalPosition,
               target.rcMonitor.left - target.rcWork.left,
               target.rcMonitor.top - target.rcWork.top);
  }
  SetWindowPlacement(window_, &plain);

  active_ = true;
  SetWindowPos(window_, HWND_TOPMOST, x, y, window_width, window_height,
               SWP_FRAMECHANGED);
  if (restyled_) restyled_();
  return true;
}

bool MiniWindowChannel::Exit() {
  if (!window_ || !active_) return false;
  RECT now;
  if (!IsIconic(window_) && GetWindowRect(window_, &now)) {
    spot_ = {now.left, now.top};
    has_spot_ = true;
  }
  active_ = false;
  if (IsIconic(window_)) ShowWindow(window_, SW_RESTORE);

  const LONG_PTR style = GetWindowLongPtr(window_, GWL_STYLE) | kResizeStyles;
  SetWindowLongPtr(window_, GWL_STYLE, style);
  SetWindowPos(window_, HWND_NOTOPMOST, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_FRAMECHANGED);

  HoldWindowPlacement(nullptr);
  SetWindowPlacement(window_, &full_placement_);
  SetForegroundWindow(window_);
  if (restyled_) restyled_();
  return true;
}
