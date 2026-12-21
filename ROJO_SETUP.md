# Roblox Studio setup (free Rojo workflow)

This repository is organized for Rojo, a free open-source tool that syncs files from this project into Roblox Studio.

## Requirements
- Roblox Studio
- GitHub Desktop (or Git)
- Rojo
- The Rojo Studio plugin

## First-time connection
1. Clone `igurren/BlackCloverCivilization` with GitHub Desktop.
2. Check out the `chatgpt/v0.1-foundation` branch.
3. Install the Rojo command-line tool and the Rojo plugin in Roblox Studio using the official Rojo installation guide.
4. Open the existing `BlackCloverCivilization.rbxl` place in Studio.
5. From the cloned repository folder, run `rojo serve default.project.json`.
6. In Studio, open the Rojo plugin, connect to the local server, and sync the project.
7. Press Play to test. The server creates the four kingdom spawn areas at runtime.

## Notes
- Do not publish the experience publicly just to test. Use a private test experience.
- DataStore testing requires the place to be published and Studio API access to be enabled in Game Settings > Security. Use a test experience, not a production data store.
- The current prototype defaults are in `src/Shared/GameConfig.lua`.
- The code has not yet been verified in Studio. Treat this as the first integration test, not a finished playable release.
- If the Rojo sync reports errors, stop and share the exact error output before changing files manually.

Official installation instructions: https://rojo.space/docs/v7/getting-started/installation/
