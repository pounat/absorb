#ifndef RUNNER_FLUTTER_WINDOW_H_
#define RUNNER_FLUTTER_WINDOW_H_

#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>

#include <memory>

#include "audio_window_channel.h"
#include "media_controls_channel.h"
#include "full_screen_channel.h"
#include "mini_window_channel.h"
#include "startup_channel.h"
#include "win32_window.h"
#include "window_backdrop_channel.h"

// A window that does nothing but host a Flutter view.
class FlutterWindow : public Win32Window {
 public:
  // Creates a new FlutterWindow hosting a Flutter view running |project|.
  explicit FlutterWindow(const flutter::DartProject& project);
  virtual ~FlutterWindow();

 protected:
  // Win32Window:
  bool OnCreate() override;
  void OnDestroy() override;
  LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
                         LPARAM const lparam) noexcept override;

 private:
  // The project to run.
  flutter::DartProject project_;

  // The Flutter instance hosted by this window.
  std::unique_ptr<flutter::FlutterViewController> flutter_controller_;

  // Decodes audio windows for transcription.
  std::unique_ptr<AudioWindowChannel> audio_window_channel_;
  std::unique_ptr<MediaControlsChannel> media_controls_channel_;
  std::unique_ptr<WindowBackdropChannel> window_backdrop_channel_;
  std::unique_ptr<MiniWindowChannel> mini_window_channel_;
  std::unique_ptr<FullScreenChannel> full_screen_channel_;
  std::unique_ptr<StartupChannel> startup_channel_;
};

#endif  // RUNNER_FLUTTER_WINDOW_H_
