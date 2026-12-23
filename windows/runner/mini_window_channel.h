#ifndef RUNNER_MINI_WINDOW_CHANNEL_H_
#define RUNNER_MINI_WINDOW_CHANNEL_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <functional>
#include <memory>
#include <optional>

// Windows side of com.barnabas.absorb/mini_window: shrinks the window to a
// small player that stays on top of other windows and cannot be resized, and
// puts it back where it was afterwards. While it is small, the place saved
// for the next launch is the one the full window had.
class MiniWindowChannel {
 public:
  // |restyled| runs after the window's frame was changed, which can drop
  // what was set on the frame before.
  MiniWindowChannel(flutter::BinaryMessenger* messenger, HWND window,
                    std::function<void()> restyled);

  // Keeps the small window at its size whatever Windows asks of it. Dragging
  // a window that was snapped to a side, for one, gives it its old size back.
  // Has a value when the message needs no more handling.
  std::optional<LRESULT> HandleMessage(HWND window, UINT message,
                                       WPARAM wparam, LPARAM lparam);

 private:
  void HandleCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
  bool Enter(double width, double height);
  bool Exit();
  SIZE SizeForDpi(UINT dpi) const;

  HWND window_;
  std::function<void()> restyled_;
  bool active_ = false;
  // What the small window shows, in logical pixels, and the whole window
  // around it in real ones.
  double width_ = 300;
  double height_ = 424;
  SIZE size_ = {};
  WINDOWPLACEMENT full_placement_ = {};
  // Where the small window was last left, so it comes back there.
  bool has_spot_ = false;
  POINT spot_ = {};
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif  // RUNNER_MINI_WINDOW_CHANNEL_H_
