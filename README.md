# Stream Monitor — YouTube Live & MP4

A single-page tool to monitor a live stream's **health** and **colour information**.

- **YouTube mode** — paste a YouTube live/watch URL. Reports resolution/quality, buffer
  health, playback state, and rebuffer/stall events (used as a network-trouble proxy —
  YouTube does not expose true packet loss to embeds). Optional colour capture via
  screen/tab share.
- **MP4 mode** — upload a local video file. Because it's same-origin, this gives
  **real dropped-frame counts**, true resolution, buffer health, and **automatic colour
  sampling** (average RGB, hex, brightness/luma, warm/cool tone, live brightness graph) —
  no screen share needed.

## Run it locally

Colour capture and the YouTube embed need a real origin (not a `file://` path).

**Easiest (macOS):** double-click `Start Stream Monitor.command`. It serves the folder and
opens your browser at `http://localhost:8000`.

**Manual:** in this folder, run:

```bash
python3 -m http.server 8000
```

then open <http://localhost:8000>.

> MP4 testing works even by opening `index.html` directly. Only the YouTube embed and
> screen-capture colour require localhost/https.

## Host it free on GitHub Pages

1. Create a new repository on GitHub (e.g. `stream-monitor`).
2. From this folder:

   ```bash
   git init
   git add index.html README.md
   git commit -m "Stream monitor: YouTube + MP4 health & colour"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/stream-monitor.git
   git push -u origin main
   ```

3. In the repo: **Settings → Pages → Build and deployment → Source: Deploy from a branch**,
   pick `main` / `/root`, save.
4. Your live URL appears in a minute at `https://YOUR-USERNAME.github.io/stream-monitor/`.

Because it's served over `https`, error 153 is gone and colour capture works for anyone.

## Notes on limits

- **Packet loss / dropped frames on YouTube:** not exposed to embedded players (only in
  YouTube's private "Stats for nerds"). Rebuffer events are the closest available signal.
- **Colour from YouTube:** browsers block direct pixel reads of cross-origin video, so
  YouTube colour uses screen/tab capture. MP4 files are read directly.
- **Error 150 / 101:** the video's owner disabled embedding (e.g. Sky News). Use a stream
  that allows embedding, such as `https://www.youtube.com/watch?v=jfKfPfyJRdk`.
