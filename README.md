# Project Norven

An original multiplayer VR movement game for Meta Quest 2, Quest 3, and Quest 3S.

## Engine
- Godot 4
- OpenXR for headset and controller integration
- GDScript for gameplay systems
- Android / ARM64 as the standalone Quest target

## Project goals
- Build an original arm-driven VR locomotion system.
- Support standalone Meta Quest builds.
- Keep the game, code, art, audio, maps, UI, and branding original.
- Develop in small, testable stages with performance in mind.

## Current status
**Stage 0 — Godot foundation.** The repository is being migrated from an initial Unity scaffold to Godot. The first Godot project files provide a basic XR scene and OpenXR startup check. Locomotion and multiplayer are not implemented yet.

## Repository layout
- `Scenes` — Godot scenes
- `Scripts/XR` — XR startup and player-rig scripts
- `Documentation` — setup notes and development plan
- `project.godot` — Godot project configuration

## Getting started
1. Install a compatible Godot 4 release on a supported computer or hosted development environment.
2. Install the Godot OpenXR vendors/features needed for your Quest setup, following the current Godot XR documentation.
3. Open this repository's `project.godot` in Godot.
4. Configure Android export support and the OpenXR Android runtime settings.
5. Test tracking and comfort on a Quest headset before adding movement.

## Target platform
- Meta Quest 2, Quest 3, and Quest 3S
- Android / ARM64
- OpenXR

## Important
This is an independent VR project. It uses original branding, code, assets, maps, audio, and online services. It does not use Gorilla Tag branding, proprietary assets, servers, or code.

## Build note
GitHub stores the project files but does not itself run Godot or export a Quest APK. A compatible Godot build environment and actual headset testing are still required.
