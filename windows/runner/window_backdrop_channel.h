#ifndef RUNNER_WINDOW_BACKDROP_CHANNEL_H_
#define RUNNER_WINDOW_BACKDROP_CHANNEL_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <memory>

// Windows side of com.barnabas.absorb/window_backdrop: puts Windows 11's Mica
// or frosted material behind the window, where it shows through anything the
// app leaves clear, and keeps the title bar on the app's light or dark theme
// instead of the system's.
class WindowBackdropChannel {
 public:
  WindowBackdropChannel(flutter::BinaryMessenger* messenger, HWND window);

  // Puts the app's choice back after Windows restyles the window. False when
  // the app has not chosen yet, so the window keeps following the system.
  bool Reapply();

  // Whether Mica or the frosted material is on the window. Windows drops
  // either one the moment the window stops being the active one.
  bool MaterialOn() const;

 private:
  void HandleCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
  bool Apply();

  HWND window_;
  bool chosen_ = false;
  bool dark_ = true;
  int backdrop_ = 1;
  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif  // RUNNER_WINDOW_BACKDROP_CHANNEL_H_
