# Project Norven

An original multiplayer VR movement game for Meta Quest 2, Quest 3, and Quest 3S.

## Project goals
- Build an original arm-driven VR locomotion system.
- Support standalone Android/Meta Quest builds.
- Keep the game, code, art, audio, maps, UI, and branding original.
- Develop in small, testable stages with performance in mind.

## Current status
**Stage 0 — repository foundation.** This repository currently contains the project plan and starter Unity scripts. A Unity Editor environment is still required to import, configure, and build the project.

## Target platform
- Unity 2022.3 LTS (planned baseline; confirm the exact installed editor before importing)
- Android / ARM64
- OpenXR with the appropriate Meta Quest runtime support
- Quest 2, Quest 3, and Quest 3S

## Repository layout
- `Assets/Scripts/Player` — player rig and movement code
- `Documentation` — setup notes and development plan
- `Packages` and `ProjectSettings` — generated/configured by Unity when the project is initialized

## Getting started
1. Install a compatible Unity Editor on a supported computer or use a hosted Unity development environment.
2. Create a 3D Unity project and enable Android Build Support.
3. Add the required XR Plug-in Management and OpenXR packages.
4. Copy the contents of this repository into the Unity project root.
5. Configure the Meta Quest/OpenXR features, input actions, and Android settings before building.

See [the project plan](Documentation/PROJECT_PLAN.md) for the staged roadmap.

## Important
This is an independent fan-inspired VR project. It does not use Gorilla Tag branding, proprietary assets, servers, or code.
