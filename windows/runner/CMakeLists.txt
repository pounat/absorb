cmake_minimum_required(VERSION 3.14)
project(runner LANGUAGES CXX)

# Define the application target. To change its name, change BINARY_NAME in the
# top-level CMakeLists.txt, not the value here, or `flutter run` will no longer
# work.
#
# Any new source files that you add to the application should be added here.
add_executable(${BINARY_NAME} WIN32
  "audio_window_channel.cpp"
  "flutter_window.cpp"
  "main.cpp"
  "media_controls_channel.cpp"
  "full_screen_channel.cpp"
  "mini_window_channel.cpp"
  "startup_channel.cpp"
  "utils.cpp"
  "win32_window.cpp"
  "window_backdrop_channel.cpp"
  "window_placement.cpp"
  "${FLUTTER_MANAGED_DIR}/generated_plugin_registrant.cc"
  "Runner.rc"
  "runner.exe.manifest"
)

# Apply the standard set of build settings. This can be removed for applications
# that need different build settings.
apply_standard_settings(${BINARY_NAME})

# Add preprocessor definitions for the build version.
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION=\"${FLUTTER_VERSION}\"")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MAJOR=${FLUTTER_VERSION_MAJOR}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_MINOR=${FLUTTER_VERSION_MINOR}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_PATCH=${FLUTTER_VERSION_PATCH}")
target_compile_definitions(${BINARY_NAME} PRIVATE "FLUTTER_VERSION_BUILD=${FLUTTER_VERSION_BUILD}")

# A dev build (--dart-define=DEV_BUILD=true) is its own app, "Absorb Dev",
# with its own icon, settings and window position, so it installs beside the
# released one. The Flutter tool hands the defines over base64 encoded; this
# is DEV_BUILD=true.
file(READ "${FLUTTER_MANAGED_DIR}/ephemeral/generated_config.cmake" ABSORB_FLUTTER_CONFIG)
string(FIND "${ABSORB_FLUTTER_CONFIG}" "REVWX0JVSUxEPXRydWU=" ABSORB_DEV_AT)
if(NOT ABSORB_DEV_AT EQUAL -1)
  target_compile_definitions(${BINARY_NAME} PRIVATE "ABSORB_DEV")
endif()

# Disable Windows macros that collide with C++ standard library functions.
target_compile_definitions(${BINARY_NAME} PRIVATE "NOMINMAX")

# Add dependency libraries and include directories. Add any application-specific
# dependencies here.
target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_app)
target_link_libraries(${BINARY_NAME} PRIVATE "dwmapi.lib")
# Media Foundation, for decoding audio windows for transcription.
target_link_libraries(${BINARY_NAME} PRIVATE "mfplat.lib" "mfreadwrite.lib" "mfuuid.lib")
# WinRT, for the System Media Transport Controls.
target_link_libraries(${BINARY_NAME} PRIVATE "windowsapp.lib")
target_include_directories(${BINARY_NAME} PRIVATE "${CMAKE_SOURCE_DIR}")

# Run the Flutter tool portions of the build. This must not be removed.
add_dependencies(${BINARY_NAME} flutter_assemble)
