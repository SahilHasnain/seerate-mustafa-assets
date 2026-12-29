$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ytDlp = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\yt-dlp.yt-dlp_Microsoft.Winget.Source_8wekyb3d8bbwe\yt-dlp.exe"
$deno = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\DenoLand.Deno_Microsoft.Winget.Source_8wekyb3d8bbwe"
$ffmpeg = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\yt-dlp.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-N-129398-gbfce5ca571-win64-gpl\bin"
$env:Path = "$deno;$ffmpeg;$env:Path"

$playlists = @(
  @{
    Name = 'shifa-shareef-series'
    Url = 'https://www.youtube.com/playlist?list=PLdn9K-wluuapyKZv0fvsgjxooY0t39neI'
  },
  @{
    Name = 'shamail-e-tirmizi-series'
    Url = 'https://www.youtube.com/playlist?list=PLdn9K-wluuaqAVMgNNYYt2tN3a9eNHGas'
  }
)

foreach ($playlist in $playlists) {
  $output = Join-Path $root "audio/$($playlist.Name)/%(playlist_index)03d-%(id)s.%(ext)s"
  $log = Join-Path $root "manifests/$($playlist.Name)-download.log"
  & $ytDlp --js-runtimes deno --yes-playlist --ignore-errors --continue --no-overwrites --extract-audio --audio-format m4a --audio-quality 0 --write-info-json --write-thumbnail --output $output $playlist.Url 2>&1 | Tee-Object -FilePath $log -Append
}
