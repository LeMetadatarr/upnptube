# Control
<!-- agent-hint
covers: control API, errors, upnptube-mpris
source: src/upnptube/control.py, src/upnptube/mpris.py, contrib/upnptube-mpris.service
generated: no
verify: python ../.github/scripts/check_examples.py
see: how-it-works.md
-->

Other programs control the renderers over HTTP, on the port of the streams. The API has no password, so each computer that reaches the port can use it.

## Example

This call plays a URL on a renderer whose name has the word `living`:

```bash
curl -X POST http://127.0.0.1:8100/api/play -d '{"url": "https://youtu.be/dQw4w9WgXcQ", "renderer": "living"}'
```

`renderer` is a part of the name, the UDN or the location URL. Without it, the request goes to the only renderer.

| Request | Body or query | Result |
| :--- | :--- | :--- |
| `GET /api/renderers` | | `name`, `udn` and `location` of each renderer that is ready |
| `GET /api/status` | `?renderer=` | `renderer`, `state`, `title`, `artist`, `video_id`, `position`, `duration`, `volume`, `muted`, `has_previous`, `has_next`, `senders` |
| `GET /api/pairing-code` | `?renderer=` | A TV code to link the YouTube app, see the limit in the [README](../README.md) |
| `POST /api/play` | `{"url": …}` | Play a URL. A YouTube link goes into the queue, with autoplay after it |
| `POST /api/pause`, `resume`, `stop`, `next`, `previous` | | Control the player |
| `POST /api/volume` | `{"volume": 0 to 100}` | Set the volume |
| `POST /api/seek` | `{"position": seconds}` | Play the track from a position |

A failed request gives a JSON object with `error`. The status is 404 when no renderer matches, 400 for a wrong request or several matches, and 502 when the renderer or yt-dlp fails, or YouTube gives no TV code.

The phone and the API drive the same player, so the app shows what the API plays.

## Desktop media controls

`upnptube-mpris` shows each renderer as an MPRIS player on the D-Bus session bus, so desktop media controls and KDE Connect can control it. It reads the control API and runs in the desktop session, apart from the service. In the clone:

```bash
uv tool install --prerelease=allow '.[mpris]'
cp contrib/upnptube-mpris.service ~/.config/systemd/user/
systemctl --user enable upnptube-mpris
systemctl --user start upnptube-mpris
```

| Option | Default | Use |
| :--- | :--- | :--- |
| `--server` | `http://127.0.0.1:8100` | Control API. For another host, add this option to `ExecStart` |
| `--poll` | `1.0` | Seconds between status reads |
| `-v`, `--verbose` | off | Log each failed call |

A player has the bus name `org.mpris.MediaPlayer2.upnptube.<renderer name>`, such as `org.mpris.MediaPlayer2.upnptube.Living_Room_Stereo`. When two renderers get the same bus name, the second one ends in a code from its UDN. A renderer that gives no status shows as stopped. The bridge does not connect again after a restart of the session bus. Restart it with `systemctl --user restart upnptube-mpris`.

---
[← Prev](setup.md) · [Home](index.md) · [Next →](how-it-works.md)
