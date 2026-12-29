#ifndef RUNNER_STARTUP_CHANNEL_H_
#define RUNNER_STARTUP_CHANNEL_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>

#include <memory>

// Windows side of com.barnabas.absorb/startup: whether the app opens when
// the user signs in to Windows. It is this user's entry in the Run list,
// the one Task Manager shows under Startup apps.
class StartupChannel {
 public:
  explicit StartupChannel(flutter::BinaryMessenger* messenger);

 private:
  void HandleCall(
      const flutter::MethodCall<flutter::EncodableValue>& call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);

  std::unique_ptr<flutter::MethodChannel<flutter::EncodableValue>> channel_;
};

#endif  // RUNNER_STARTUP_CHANNEL_H_
