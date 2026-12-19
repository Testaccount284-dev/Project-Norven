# Project Norven browser demo

This folder contains an early browser-based 3D prototype, separate from the Godot project.

## Publish with GitHub Pages

1. Open the repository on GitHub.
2. Go to **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Choose branch **main** and folder **/docs**, then save.
5. Wait for GitHub Pages to publish. The site URL will be shown on that settings page.

Open the published HTTPS URL in a desktop browser first, then try it in the Meta Quest Browser. The page uses Three.js from a CDN, so an internet connection is required.

## Prototype controls

- Desktop: click the scene, use WASD to move, and move the mouse to look around. Press Escape to release the mouse.
- Quest: choose **Enter VR** if the Quest Browser offers it. The first test is only for rendering and controller tracking markers; arm-swing movement is not enabled yet.

## Limitations

This is an early WebXR prototype, not a native Quest APK. WebXR requires a compatible browser and a secure HTTPS origin. Controller availability and performance must be tested on the actual headset. The browser demo does not yet connect to the Godot game or multiplayer services.
