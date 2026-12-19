# Godot 4 + OpenXR setup

This guide covers the initial local setup for Project Norven. The repository is source code; it does not itself provide a running editor or a built Quest APK.

## Required tools

- A Godot 4.x build with the OpenXR support required by the project.
- Godot Android export templates matching the installed Godot version.
- Android SDK and Java toolchain versions supported by that Godot release.
- A Meta Quest headset for real-device testing.

Use the official Godot documentation for current version-specific instructions:
- https://docs.godotengine.org/
- https://docs.godotengine.org/en/stable/tutorials/xr/setting_up_xr.html
- https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

## Open the project

1. Clone or download this repository.
2. Open Godot's Project Manager.
3. Choose **Import** and select the repository's `project.godot`.
4. Open the project and run the main scene.
5. On a computer without an OpenXR runtime, a warning that OpenXR was not found is expected. This does not validate headset operation.

## Quest Android export

1. Install the Android build template and SDK components required by the installed Godot version.
2. Add an Android export preset.
3. Set the architecture to ARM64.
4. Configure the package identifier, app name, and signing settings.
5. Enable/configure the OpenXR Android support according to the current Godot and Meta Quest documentation.
6. Export a development APK and install it on a test headset using an approved developer workflow.

Do not assume a desktop OpenXR run proves Android/Quest compatibility. Validate the exported APK on the actual target headset.

## Current test scene

The main scene is `Scenes/xr_test_scene.tscn`. It currently contains:
- An OpenXR startup script that attempts to initialize the OpenXR interface.
- An XR origin with a headset camera and left/right controller nodes.
- A simple floor visual and collision surface.
- A player-rig script that checks that its tracking nodes are connected.
- A first-pass arm-swing locomotion prototype attached beneath the XR origin.

## Validation status

The scene references and script paths have been reviewed in the repository, but the project has not yet been run successfully in Godot or tested on a Quest headset. Controller tracking, locomotion behavior, Android export, and multiplayer are not yet validated. Treat arm-swing locomotion as experimental until it has been tested on-device.
