# upnptube
<!-- agent-hint
covers: what upnptube does, the known limit, install, one example, links
source: src/upnptube/__main__.py, src/upnptube/media.py, compose.yaml, pyproject.toml
generated: no
verify: python ../.github/scripts/check_examples.py
see: docs/index.md
-->

Cast from the YouTube and YouTube Music apps to DLNA/UPnP renderers, such as Wi-Fi speakers, amplifiers and smart TVs. upnptube plays audio only.

**Known limit:** YouTube refuses to bind a new screen ([issue 3](https://github.com/LeMetadatarr/upnptube/issues/3)). A renderer with a new screen id does not accept a cast from the YouTube app, by DIAL or by TV code. The [control API](docs/control.md) plays URLs without that session.

## Run

On a computer in the same network as the renderers:

```bash
git clone https://github.com/LeMetadatarr/upnptube
cd upnptube
cp .env.example .env
docker compose up -d --build
```

[Setup](docs/setup.md) also gives the install without Docker.

## Example

upnptube puts a YouTube link in its queue. It gives every other URL to yt-dlp and plays it outside the queue. This call shows how it reads a URL. It sends nothing.

```python
from upnptube.media import youtube_link

print(youtube_link("https://youtu.be/dQw4w9WgXcQ"))
print(youtube_link("https://www.youtube.com/playlist?list=PL123"))
print(youtube_link("https://example.com/audio.mp3"))
```

```text
('dQw4w9WgXcQ', None)
(None, 'PL123')
None
```

## Documentation

| Page | Content |
| :--- | :--- |
| [Index](docs/index.md) | The reading order |
| [Setup](docs/setup.md) | Docker, uv, options and ports |
| [Control](docs/control.md) | The control API and the desktop media controls |
| [How it works](docs/how-it-works.md) | Discovery, cast, audio and limits |

You are responsible for the [terms of YouTube](https://www.youtube.com/t/terms).

## Licence

Apache-2.0. See `LICENSE` and `NOTICE`.
