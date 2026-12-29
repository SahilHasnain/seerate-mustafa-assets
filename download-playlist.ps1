param(
  [Parameter(Mandatory = $true)]
  [ValidateSet('shifa-shareef-series', 'shamail-e-tirmizi-series')]
  [string]$PlaylistName
)

$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$ytDlp = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\yt-dlp.yt-dlp_Microsoft.Winget.Source_8wekyb3d8bbwe\yt-dlp.exe"
$deno = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\DenoLand.Deno_Microsoft.Winget.Source_8wekyb3d8bbwe"
$ffmpeg = "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\yt-dlp.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-N-129398-gbfce5ca571-win64-gpl\bin"
$env:Path = "$deno;$ffmpeg;$env:Path"

$urls = @{
  'shifa-shareef-series' = 'https://www.youtube.com/playlist?list=PLdn9K-wluuapyKZv0fvsgjxooY0t39neI'
  'shamail-e-tirmizi-series' = 'https://www.youtube.com/playlist?list=PLdn9K-wluuaqAVMgNNYYt2tN3a9eNHGas'
}

$output = Join-Path $root "audio/$PlaylistName/%(playlist_index)03d-%(id)s.%(ext)s"
$log = Join-Path $root "manifests/$PlaylistName-download.log"

& $ytDlp `
  --js-runtimes deno `
  --yes-playlist `
  --ignore-errors `
  --continue `
  --no-overwrites `
  --extract-audio `
  --audio-format m4a `
  --audio-quality 0 `
  --write-info-json `
  --write-thumbnail `
  --output $output `
  $urls[$PlaylistName] 2>&1 | Tee-Object -FilePath $log -Append
