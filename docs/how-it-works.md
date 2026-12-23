# How it works
<!-- agent-hint
covers: discovery, cast, audio path, queue, limits
source: src/upnptube/app.py, src/upnptube/renderer.py, src/upnptube/media.py, src/upnptube/lounge.py, src/upnptube/dial.py
generated: no
verify: python ../.github/scripts/check_examples.py
see: setup.md
-->

This page follows a cast from the phone to the renderer.

```mermaid
flowchart LR
  P[YouTube app] -->|DIAL or TV code| U[upnptube]
  P <-->|Lounge servers| U
  U -->|yt-dlp and ffmpeg| S[HTTP stream]
  U -->|AVTransport and RenderingControl| R[Renderer]
  R -->|reads| S
```

upnptube searches the network for UPnP media renderers. For each one it starts a DIAL server with the application `YouTube`, and binds a screen session for YouTube and one for YouTube Music to the Lounge servers of YouTube. A phone sends a pairing code by DIAL, or a user types the TV code. The bind of a new screen fails ([issue 3](https://github.com/LeMetadatarr/upnptube/issues/3)).

From the app you can play, pause, seek, skip, queue videos and change the volume.

yt-dlp downloads the audio and ffmpeg passes it to the renderer. AAC goes as an ADTS stream without a re-encode. Other codecs become MP3.

upnptube reads the state of the renderer each second. At the end of a track, the next video of the queue plays, or the autoplay video after the last one. When a stream stops before the end of its track, upnptube loads it again at the same position, at most two times. When the last phone leaves, the queue clears if every phone disconnected on purpose.

The Lounge protocol follows [yt-cast-receiver](https://github.com/patrickkfkan/yt-cast-receiver).

## Limits

- The renderer must play AAC in ADTS, or MP3.
- A seek, or a resume after a pause of more than 60 seconds, downloads the audio again up to that position.

---
[← Prev](control.md) · [Home](index.md)
