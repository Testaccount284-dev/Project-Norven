# Project Norven

Project Norven is an original multiplayer VR movement game in development for Meta Quest 2, Quest 3, and Quest 3S.

The project is moving to **Godot 4**. Unity is not the planned engine.

## Technology

- **Engine:** Godot 4.x
- **VR standard:** OpenXR
- **Gameplay language:** GDScript
- **Quest platform:** Android / ARM64
- **Source control:** Git and GitHub

## Vision

Project Norven aims to include:

- Original arm-driven VR locomotion.
- Comfortable, responsive headset and controller tracking.
- Multiplayer sessions and player interactions.
- Original maps, characters, art, audio, UI, and branding.
- Performance suitable for standalone Quest headsets.

All game systems and creative assets will be developed independently. Project Norven will not use Gorilla Tag's proprietary code, branding, assets, or online services.

## Development status

**Early setup / engine migration.** This repository is being prepared for Godot 4 and OpenXR. The game is not yet a playable VR build. Core systems such as the XR player rig, arm-driven movement, networking, maps, and menus still need to be implemented and tested.

## Planned project structure

```text
Project-Norven/
├── Assets/
│   ├── Audio/
│   ├── Materials/
│   └── Models/
├── Documentation/
│   ├── PROJECT_PLAN.md
│   └── GODOT_SETUP.md
├── Scenes/
│   ├── Player/
│   └── World/
├── Scripts/
│   ├── Player/
│   ├── Movement/
│   └── Multiplayer/
├── project.godot
└── README.md
```

Folders and files will be added as their systems are created.

## Getting started

1. Install a compatible Godot 4 release on a supported computer or hosted development environment.
2. Install and configure the Godot OpenXR support required for Android/Meta Quest.
3. Open the project's `project.godot` file in Godot.
4. Configure the Android export templates, SDK, and Quest OpenXR settings.
5. Test headset tracking and controller input before implementing locomotion.
6. Test each movement change on a headset and check comfort and performance.

For current setup details, see the [official Godot documentation](https://docs.godotengine.org/) and [Godot OpenXR documentation](https://docs.godotengine.org/en/stable/tutorials/xr/setting_up_xr.html).

## Target devices

- Meta Quest 2
- Meta Quest 3
- Meta Quest 3S

## Building

GitHub stores and versions the source files; it does not automatically run Godot or create a Quest APK. Exporting requires a compatible Godot environment with Android export tools configured. The resulting build must be tested on real Quest hardware.

A Chromebook can be used to edit and manage the repository through browser-based tools, but it may not be able to run the full Godot editor or export workflow locally. A compatible hosted build environment or another supported computer may be needed.

## Project principles

- Keep the game original and independently developed.
- Prefer readable, maintainable scripts and small development steps.
- Test performance on the target Quest devices.
- Prioritize player comfort, reliable tracking, and stable multiplayer.
