# MenuCam

Record video on your Mac from your phone over Tailscale.

**[Download MenuCam 1.6.1](https://github.com/ethan6945/MenuCam/releases/download/v1.6.1/MenuCam-1.6.1-macOS-arm64.zip)** · [SHA-256](https://github.com/ethan6945/MenuCam/releases/download/v1.6.1/SHA256SUMS.txt) · Apple Silicon · macOS 13+

<p align="center">
  <img src="docs/screenshots/menu-bar.png" width="430" alt="MenuCam menu bar panel with example addresses and the Copy Control Link button">
</p>

<p align="center">
  <img src="docs/screenshots/web-authorization.png" width="30%" alt="Authorize a device">
  <img src="docs/screenshots/web-control.png" width="30%" alt="Recording timer and Stop &amp; Save button">
  <img src="docs/screenshots/web-saved.png" width="30%" alt="Saved video duration and location">
</p>

## Quick start

1. Unzip MenuCam, move it to Applications, and open it. Allow camera access and, optionally, microphone access.
2. **First-time setup:** Connect both devices to the same Tailscale network. On your Mac, open MenuCam from the menu bar, right-click the **Tailscale** address, and choose **Copy Link**. You can also click **Copy Control Link**.
3. Open the full link on your phone. If **Device Authorization** appears, paste the link and tap **Authorize & Connect**. Keep the link private.
4. Tap **Start Recording**. The Mac screen goes black and the menu bar icon disappears.
5. Tap **Stop & Save** or press a key on your Mac. Videos are saved to `~/Movies/MenuCam/` by default.

Reopen MenuCam to restore the menu bar icon. Choose **Quit** to exit.

## Framing

Center Stage is off. Before recording, open the preview using the bottom-right button in the menu bar panel. Hover over the preview in the macOS Video menu to adjust zoom.

[Buy Me a Coffee](https://buymeacoffee.com/ethan6945)
