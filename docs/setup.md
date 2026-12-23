# Setup
<!-- agent-hint
covers: Docker Compose, install with uv, settings, options, ports
source: compose.yaml, Dockerfile, docker/entrypoint.sh, .env.example, src/upnptube/__main__.py, pyproject.toml
generated: no
verify: python ../.github/scripts/check_examples.py
see: control.md
-->

This page starts the service with Docker or with uv. The computer must be in the same network as the phones and the renderers.

## Docker Compose

```bash
git clone https://github.com/LeMetadatarr/upnptube
cd upnptube
cp .env.example .env
docker compose up -d --build
```

The container uses the host network, because phones find the renderers by SSDP multicast. The screen ids are in the `upnptube-data` volume, so they stay after a restart.

| Setting in `.env` | Default | Use |
| :--- | :--- | :--- |
| `DIAL_PORT` | `3100` | DIAL port of the first renderer. Each next renderer uses the next port |
| `HTTP_PORT` | `8100` | Audio streams and control API |
| `SCREEN_NAME` | `🔊 {name}` | Name of a renderer in the YouTube app. `{name}` is its own name |
| `YTDLP_UPDATE` | `true` | Update yt-dlp at each start of the container |

The image has the [bgutil PO token plugin](https://github.com/Brainicism/bgutil-ytdlp-pot-provider) for yt-dlp. yt-dlp uses a bgutil provider that listens on `127.0.0.1:4416` of the host.

## Without Docker

You need Python 3.11 or later, ffmpeg, and a JavaScript runtime for yt-dlp, such as deno.

```bash
git clone https://github.com/LeMetadatarr/upnptube
cd upnptube
uv tool install --prerelease=allow .
upnptube
```

| Option | Default | Use |
| :--- | :--- | :--- |
| `--dial-port` | `3100` | DIAL port of the first renderer |
| `--http-port` | `8100` | Audio streams and control API |
| `--name` | `🔊 {name}` | Name of a renderer in the YouTube app |
| `--state-dir` | `~/.local/state/upnptube` | Folder of the screen ids. `XDG_STATE_HOME` moves it |
| `--ytdlp-arg` | none | One more yt-dlp option, repeatable, such as `--ytdlp-arg=--cookies=/data/cookies.txt` |
| `-v`, `--verbose` | off | Log the protocol messages |

## Ports

| Port | Protocol | Use |
| :--- | :--- | :--- |
| 1900 | UDP | SSDP: find renderers, and let the YouTube app find upnptube |
| 3100 and up | TCP | One DIAL server for each renderer |
| 8100 | TCP | Audio streams for the renderers, and the control API |

---
[← Prev](index.md) · [Home](index.md) · [Next →](control.md)
