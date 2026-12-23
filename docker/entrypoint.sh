#!/bin/sh
# YouTube changes break old yt-dlp releases within weeks, so start with the latest one.
if [ "${YTDLP_UPDATE:-true}" = "true" ]; then
    # each yt-dlp release accepts one yt-dlp-ejs release, so install the one it names
    { uv pip install --quiet --prerelease=allow --upgrade yt-dlp bgutil-ytdlp-pot-provider \
        && uv pip install --quiet "$(python -c 'from importlib.metadata import requires; print(next(r for r in requires("yt-dlp") if r.startswith("yt-dlp-ejs==")).split(";")[0])')"; } \
        || echo "entrypoint: cannot update yt-dlp; using the installed version" >&2
fi
exec upnptube --state-dir /data --dial-port "${DIAL_PORT:-3100}" --http-port "${HTTP_PORT:-8100}" \
    --name "${SCREEN_NAME:-🔊 {name\}}" "$@"
