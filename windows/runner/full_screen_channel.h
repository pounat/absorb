#ifndef RUNNER_FULL_SCREEN_CHANNEL_H_
#define RUNNER_FULL_SCREEN_CHANNEL_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <functional>
#include <memory>

// Windows side of com.barnabas.absorb/full_screen: the window covers the
// whole screen it is on, taskbar and title bar included, and goes back to
// where it was afterwards. While it is full screen, the place saved for the
// next launch is the one it had before.
class FullScreenChannel {
 public:
  // |restyled| runs after the window's frame was changed, which can drop
  // what was set on the frame before.
  FullScreenChannel(flutter::BinaryMessenger* messenger, HWND window,
                    std::function<void()> restyled);

  bool active() const { return active_; }

 private:
  void HandleCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
  bool Enter();
  bool Exit();

  HWND window_;
  std::function<void()> restyled_;
  bool active_ = false;
  LONG_PTR style_ = 0;
  WINDOWPLACEMENT placement_ = {};
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif  // RUNNER_FULL_SCREEN_CHANNEL_H_
