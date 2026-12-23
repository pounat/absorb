#include "flutter_window.h"

#include <optional>

#include "flutter/generated_plugin_registrant.h"

FlutterWindow::FlutterWindow(const flutter::DartProject& project)
    : project_(project) {}

FlutterWindow::~FlutterWindow() {}

bool FlutterWindow::OnCreate() {
  if (!Win32Window::OnCreate()) {
    return false;
  }

  RECT frame = GetClientArea();

  // The size here must match the window dimensions to avoid unnecessary surface
  // creation / destruction in the startup path.
  flutter_controller_ = std::make_unique<flutter::FlutterViewController>(
      frame.right - frame.left, frame.bottom - frame.top, project_);
  // Ensure that basic setup of the controller was successful.
  if (!flutter_controller_->engine() || !flutter_controller_->view()) {
    return false;
  }
  RegisterPlugins(flutter_controller_->engine());
  audio_window_channel_ = std::make_unique<AudioWindowChannel>(
      flutter_controller_->engine()->messenger(), GetHandle());
  media_controls_channel_ = std::make_unique<MediaControlsChannel>(
      flutter_controller_->engine()->messenger(), GetHandle());
  window_backdrop_channel_ = std::make_unique<WindowBackdropChannel>(
      flutter_controller_->engine()->messenger(), GetHandle());
  mini_window_channel_ = std::make_unique<MiniWindowChannel>(
      flutter_controller_->engine()->messenger(), GetHandle(), [this] {
        if (window_backdrop_channel_) window_backdrop_channel_->Reapply();
      });
  full_screen_channel_ = std::make_unique<FullScreenChannel>(
      flutter_controller_->engine()->messenger(), GetHandle(), [this] {
        if (window_backdrop_channel_) window_backdrop_channel_->Reapply();
      });
  startup_channel_ = std::make_unique<StartupChannel>(
      flutter_controller_->engine()->messenger());
  SetChildContent(flutter_controller_->view()->GetNativeWindow());

  flutter_controller_->engine()->SetNextFrameCallback([&]() {
    this->Show();
  });

  // Flutter can complete the first frame before the "show window" callback is
  // registered. The following call ensures a frame is pending to ensure the
  // window is shown. It is a no-op if the first frame hasn't completed yet.
  flutter_controller_->ForceRedraw();

  return true;
}

void FlutterWindow::OnDestroy() {
  startup_channel_ = nullptr;
  full_screen_channel_ = nullptr;
  mini_window_channel_ = nullptr;
  window_backdrop_channel_ = nullptr;
  media_controls_channel_ = nullptr;
  audio_window_channel_ = nullptr;
  if (flutter_controller_) {
    flutter_controller_ = nullptr;
  }

  Win32Window::OnDestroy();
}

LRESULT
FlutterWindow::MessageHandler(HWND hwnd, UINT const message,
                              WPARAM const wparam,
                              LPARAM const lparam) noexcept {
  if (mini_window_channel_) {
    std::optional<LRESULT> result =
        mini_window_channel_->HandleMessage(hwnd, message, wparam, lparam);
    if (result) {
      return *result;
    }
  }
  // Give Flutter, including plugins, an opportunity to handle window messages.
  if (flutter_controller_) {
    std::optional<LRESULT> result =
        flutter_controller_->HandleTopLevelWindowProc(hwnd, message, wparam,
                                                      lparam);
    if (result) {
      return *result;
    }
  }

  switch (message) {
    case WM_FONTCHANGE:
      flutter_controller_->engine()->ReloadSystemFonts();
      break;
    case WM_NCACTIVATE:
      // Windows swaps the material for a flat color on a window it draws
      // as inactive, so the frame is always drawn as the active one.
      if (wparam == FALSE && window_backdrop_channel_ &&
          window_backdrop_channel_->MaterialOn()) {
        return DefWindowProc(hwnd, message, TRUE, lparam);
      }
      break;
    case WM_DWMCOLORIZATIONCOLORCHANGED:
      // Windows restyled the window; the app's own choice goes back on.
      if (window_backdrop_channel_ && window_backdrop_channel_->Reapply()) {
        return 0;
      }
      break;
    case AudioWindowChannel::kDoneMessage:
      if (audio_window_channel_) audio_window_channel_->DrainResults();
      return 0;
    case MediaControlsChannel::kButtonMessage:
      if (media_controls_channel_) media_controls_channel_->DispatchButton(wparam);
      return 0;
    case MediaControlsChannel::kSeekMessage:
      if (media_controls_channel_) media_controls_channel_->DispatchSeek(lparam);
      return 0;
    case MediaControlsChannel::kThumbnailMessage:
      if (media_controls_channel_) media_controls_channel_->ApplyThumbnail();
      return 0;
  }

  return Win32Window::MessageHandler(hwnd, message, wparam, lparam);
}
