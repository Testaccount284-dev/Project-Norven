# Project Norven — Development Plan

## Stage 0: Foundation
- [x] Create repository and project documentation
- [x] Add initial player rig reference script
- [ ] Initialize the Unity project in a supported Unity Editor environment
- [ ] Commit the Unity-generated Packages and ProjectSettings files

## Stage 1: XR player rig
- Configure OpenXR and the Meta Quest runtime features.
- Create a player rig with head and hand tracking references.
- Verify tracking in the headset before adding locomotion.

## Stage 2: Arm-driven locomotion
- Implement a conservative, configurable movement prototype.
- Test collision, ground contact, and comfort.
- Tune movement using in-headset tests rather than assuming desktop results.

## Stage 3: Multiplayer prototype
- Choose a networking provider and define room/session rules.
- Synchronize player position and hand/head pose with sensible update limits.
- Add reconnect and basic session error handling.

## Stage 4: Game loop and polish
- Add original maps, game modes, UI, audio, and cosmetics.
- Profile CPU, GPU, memory, and frame pacing on each target headset.
- Add accessibility and comfort options.

## Build requirements
- Android target, ARM64
- OpenXR and Meta Quest feature configuration
- Device testing on Quest 2, Quest 3, and Quest 3S
- Do not commit Unity's Library, Temp, or local build output folders

## Current limitations
The repository alone is not a Unity Editor. Unity project metadata, package resolution, XR configuration, and APK builds must be completed in an actual supported Unity Editor environment.
