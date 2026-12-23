# AGENTS.md

upnptube casts from the YouTube apps to DLNA/UPnP renderers.

| Path | Content |
| :--- | :--- |
| `src/upnptube/__main__.py` | The service and its options |
| `src/upnptube/lounge.py`, `app.py`, `dial.py`, `ssdp.py` | Cast protocol and discovery |
| `src/upnptube/renderer.py`, `upnp.py`, `player.py` | Renderer control and queue |
| `src/upnptube/media.py` | yt-dlp, ffmpeg and the stream server |
| `src/upnptube/control.py`, `mpris.py` | Control API and desktop bridge |
| `tests/` | Unit tests, MPRIS tests and `e2e_live.py` |

Setup and tests:

```bash
uv venv
uv pip install --prerelease=allow -e ".[test]"
.venv/bin/pytest tests/test_units.py tests/test_mpris.py
```

`tests/test_mpris.py` starts its own `dbus-daemon`. `tests/e2e_live.py` needs internet access and uses YouTube.

Rules:

- Do not add `mutagen`, which is GPL.
- Never edit `src/upnptube/version.py`.
