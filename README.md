# MenuCam 1.6.1 · Menu bar edition

Control a Mac camera from an authorized browser on your Tailscale network. The menu bar panel includes links for Tailscale and local access on this Mac.

**[Download MenuCam 1.6.1](https://github.com/ethan6945/MenuCam/releases/download/v1.6.1/MenuCam-1.6.1-macOS-arm64.zip)** · [SHA-256](https://github.com/ethan6945/MenuCam/releases/download/v1.6.1/SHA256SUMS.txt) · Apple Silicon · macOS 13+

The app is signed with an ad hoc signature and has not been notarized. To build from source with Xcode installed, run `zsh build.command` in the project folder.

## What's new in 1.6.1

- **Menu bar behavior.** The icon disappears when recording starts and stays hidden after saving. Open MenuCam again in Applications to bring back the icon and controls. This keeps the current session running. Choose **Quit** to exit. The macOS camera indicator remains active while the camera is in use.
- **Framing.** MenuCam disables Center Stage and leaves focus to the camera. Before recording, click **调整广角** (Adjust framing) in the menu bar panel. In the macOS Video menu, hover over the preview and zoom out as far as available. Click **完成** (Done) to close the preview. Check framing before each take because macOS controls zoom.
- **Video quality.** MenuCam prefers the highest pixel count from 720p through 3840 × 2160 at about 24–30 fps, with a fallback to system presets. The M4 MacBook Air's built-in camera is rated for 1080p video. The HEVC target at 1080p is about 12.4 Mbps, roughly twice the previous bitrate. Allow more disk space. Browser photos remain limited to 960 pixels on the long edge.

## Screenshots

### Web controls and first-time device authorization

<img src="docs/screenshots/web-control.png" width="320" alt="English recording controls with live timer"> <img src="docs/screenshots/web-authorization.png" width="320" alt="English device authorization page">

### After saving

<img src="docs/screenshots/web-saved.png" width="320" alt="Timer reset to zero with duration and save location relative to the Movies folder">

Web screenshots use demonstration data and contain no camera photos or access keys.

## Get started

1. Download the ZIP, unzip it, move `MenuCam.app` to Applications and open it.
2. Allow camera access on your Mac. For audio, also allow microphone access.
3. Connect the Mac and phone to the same Tailscale network.
4. Click the MenuCam menu bar icon to see the control address.
5. Once the **Tailscale** address appears, click **Copy Control Link** and open the full link on your phone.
6. If **Device Authorization** appears, paste the control link or access key and select **Authorize & Connect**.
7. Bookmark the full link for next time; the browser remembers authorized access.

## How to use

- **Open web control:** click the **This Mac** link in the menu bar panel for local access.
- **Start recording:** select **Start Recording** on the web page.
- **Stop from the web:** select **Stop & Save**.
- **Stop from the Mac:** press a key while blackout mode is active.
- **Take a snapshot:** quickly tap the web timer three times, with less than 450 ms between taps.
- **Hide the photo:** tap the image once to clear it and show the timer again.
- **Take a photo while recording:** the existing video stream supplies the image; recording and timing continue uninterrupted.
- **Take a photo while idle:** the camera opens briefly for one photo, then closes; no recording or blackout starts.
- **Find a saved video:** read **Saved to** below the timer; the default path starts at `Movies/MenuCam/`.
- **Check the take length:** read **Duration** in the saved result; saving time is excluded.
- **Start another take:** the main timer resets to `00:00:00` after saving.
- **Quit the app:** select **Quit** in the Mac panel or on the authenticated web page. This saves any active recording before exit.

## What happens during recording

- Black windows cover the Mac screens.
- On supported displays, MenuCam sets brightness to zero and turns off automatic brightness.
- MenuCam mutes system audio and turns off the keyboard backlight where supported.
- Stopping restores the original display, audio and keyboard settings.
- Closing the popover or stopping a take keeps the web server online.
- MenuCam keeps photos in memory without saving them to disk or browser storage.
- Videos are saved locally as mirrored MOV files, with microphone audio when permitted.
- MenuCam skips black frames at startup. The first photo may take a few seconds if the camera is idle.
- Browser tabs, bookmarks and phone home-screen shortcuts use the app’s logo.
- Only one MenuCam instance runs, avoiding competing web servers.

## Requirements and access

- Apple Silicon Mac, macOS 13+, with a camera.
- Tailscale on both devices; allow TCP **8765** to the Mac in the tailnet ACLs.
- For remote access, open the Mac’s Tailscale link on your phone. The **This Mac** link works only on the Mac running MenuCam.
- Full control links contain `#key=...`; treat them like passwords.
- The server binds only to Tailscale IPv4 `utun` addresses and `127.0.0.1` (localhost), never ordinary LAN or wildcard interfaces. Both require the same persistent access key.
- MenuCam does not configure port forwarding, Serve or Funnel. Keep the service inside the tailnet.
- macOS may ask you to confirm before opening MenuCam.

## Build and test

Xcode Command Line Tools are required to build. No third-party packages or telemetry.

```sh
./build.command
./start.command
./verify.command
```

Optional checks:

```sh
./verify.command --hardware
./verify.command --blackout
```

Default tests use synthetic video/audio and separate test ports; Tailscale must be connected. They do not use the camera. `--hardware` briefly changes and restores actual brightness/audio settings. `--blackout` briefly covers the displays and tests keyboard recovery.

The default tests check camera startup readiness, authenticated web requests, and four consecutive snapshots during one uninterrupted synthetic recording.

## Settings and recovery

- Default recording folder: `~/Movies/MenuCam`; existing folder preferences are respected.
- Access key: `~/Library/Application Support/MenuCam/remote-key`, generated locally with file permissions `0600`.
- After a crash or force-quit, relaunch MenuCam to retry restoration from its local recovery journal.
- Brightness controls use private macOS interfaces; third-party displays may not support hardware dimming.
- System-reserved keys remain under macOS control; OS-owned dialogs follow system language settings.
- If the room is lit mainly by the screen, dimming it also makes the camera scene genuinely darker.

## HTTP API

All endpoints require `Authorization: Bearer <key>` and empty request bodies. Responses use `Cache-Control: no-store`; cross-origin requests are denied.

| Endpoint | Method | Purpose |
| --- | --- | --- |
| `/api/status` | GET | Read state and elapsed time |
| `/api/start` | POST | Start a take |
| `/api/stop` | POST | Stop and save |
| `/api/snapshot` | GET | Get one current JPEG, during recording or idle |
| `/api/quit` | POST | Save any active take and quit MenuCam |

## Support

If MenuCam is useful to you, consider buying me a coffee.

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/ethan6945)
