# Seerat Mustafa audio assets

This repository stores prepared audio assets and playlist manifests for the Seerat e Mustafa app.

## Manifests

- `manifests/shifa-shareef-series.json`
- `manifests/shamail-e-tirmizi-series.json`

The JSON manifests are the machine-readable source for the future audio pipeline. The matching `.txt` files are human-readable extraction snapshots and download audit files; the app does not consume them directly.

## Audio folders

- `audio/shifa-shareef-series/`
- `audio/shamail-e-tirmizi-series/`

Audio downloads are prepared with `yt-dlp`. Keep playlist order through `playlistIndex`, and do not publish an episode until its source availability and usage permissions have been reviewed.
