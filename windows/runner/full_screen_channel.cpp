#include "full_screen_channel.h"

#include <flutter/standard_method_codec.h>

#include "window_placement.h"

FullScreenChannel::FullScreenChannel(flutter::BinaryMessenger* messenger,
                                     HWND window,
                                     std::function<void()> restyled)
    : window_(window), restyled_(std::move(restyled)) {
  channel_ = std::make_unique<flutter::MethodChannel<flutter::EncodableValue>>(
      messenger, "com.barnabas.absorb/full_screen",
      &flutter::StandardMethodCodec::GetInstance());
  channel_->SetMethodCallHandler([this](const auto& call, auto result) {
    HandleCall(call, std::move(result));
  });
}

void FullScreenChannel::HandleCall(
    const flutter::MethodCall<flutter::EncodableValue>& call,
    std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result) {
  if (call.method_name() == "enter") {
    result->Success(flutter::EncodableValue(Enter()));
    return;
  }
  if (call.method_name() == "exit") {
    result->Success(flutter::EncodableValue(Exit()));
    return;
  }
  result->NotImplemented();
}

bool FullScreenChannel::Enter() {
  if (!window_) return false;
  if (active_) return true;
  MONITORINFO monitor = {};
  monitor.cbSize = sizeof(monitor);
  if (!GetMonitorInfoW(MonitorFromWindow(window_, MONITOR_DEFAULTTONEAREST),
                       &monitor)) {
    return false;
  }
  if (!ReadWindowPlacement(window_, &placement_)) return false;
  HoldWindowPlacement(&placement_);
  style_ = GetWindowLongPtr(window_, GWL_STYLE);
  SetWindowLongPtr(window_, GWL_STYLE, style_ & ~WS_OVERLAPPEDWINDOW);
  active_ = true;
  const RECT& screen = monitor.rcMonitor;
  SetWindowPos(window_, HWND_TOP, screen.left, screen.top,
               screen.right - screen.left, screen.bottom - screen.top,
               SWP_NOOWNERZORDER | SWP_FRAMECHANGED);
  if (restyled_) restyled_();
  return true;
}

bool FullScreenChannel::Exit() {
  if (!window_ || !active_) return false;
  active_ = false;
  SetWindowLongPtr(window_, GWL_STYLE, style_);
  HoldWindowPlacement(nullptr);
  SetWindowPlacement(window_, &placement_);
  SetWindowPos(window_, nullptr, 0, 0, 0, 0,
               SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_NOOWNERZORDER |
                   SWP_FRAMECHANGED);
  if (restyled_) restyled_();
  return true;
}
