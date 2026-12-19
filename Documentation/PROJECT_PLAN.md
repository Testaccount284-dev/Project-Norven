# Project Norven — Godot Development Plan

## Stage 0: Godot foundation
- [x] Create repository and project documentation
- [x] Choose Godot 4 + OpenXR as the engine/runtime direction
- [x] Add a minimal Godot project configuration and XR test scene
- [x] Add Godot setup documentation and initial source folders
- [x] Add XR rig node references and a simple tracking-test environment
- [ ] Open and validate the project in Godot
- [ ] Configure Android export templates and Quest OpenXR settings

## Stage 1: XR player rig
- Confirm OpenXR starts on the headset.
- Verify head, left-hand, and right-hand tracking.
- Add clear tracking-status/debug information.
- Test controller tracking before enabling locomotion.

## Stage 2: Arm-driven locomotion
- Implement an original, configurable arm-driven movement prototype.
- Add collision and ground-contact handling.
- Include comfort options and conservative default movement settings.
- Tune movement through in-headset testing.

## Stage 3: Multiplayer prototype
- Select a networking provider after validating the local movement prototype.
- Define room/session rules and player limits.
- Synchronize player head and hand poses with sensible update limits.
- Add reconnect and basic session error handling.

## Stage 4: Game loop and polish
- Add original maps, game modes, UI, audio, and cosmetics.
- Profile CPU, GPU, memory, and frame pacing on each target headset.
- Add accessibility and comfort options.

## Build requirements
- Godot 4 with Android export support
- Android / ARM64 export configuration
- OpenXR Android configuration suitable for Meta Quest
- Device testing on Quest 2, Quest 3, and Quest 3S

## Current limitations
The repository contains source files only. It does not run Godot or produce an APK by itself. A compatible Godot editor/export environment and physical headset testing are required to validate the project.
