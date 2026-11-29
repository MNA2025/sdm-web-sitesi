# e-Bülten görselleri: e-posta istemcileri SVG ve web fontu desteklemediği için
# logolar/ikonlar Chrome ile 2x PNG'ye, fotoğraflar 2x JPEG'e çevrilir → bulten/img/
# Çalıştırma:  powershell -ExecutionPolicy Bypass -File _araclar\bulten_gorseller.ps1
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$site  = Split-Path $PSScriptRoot -Parent
$img   = Join-Path $site 'assets\img'
$cikti = Join-Path $site 'bulten\img'
New-Item -ItemType Directory -Force $cikti | Out-Null

# --- Fotoğraflar: kaynak, ad, genişlik, yükseklik (2x piksel), karartma (0-255, lacivert-gece) ---
$jpg = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
$ep  = New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 80L
$fotolar = @(
  @("$img\foto\cephe-aksam.jpg",        'vitrin',         1200, 800, 150),
  @("$img\haber\insa-kurul-masa.jpg",   'yayin-kurulu',    960, 640, 0),
  @("$img\foto\toplanti-salonu.jpg",    'dusunce-gundemi', 600, 600, 0),
  @("$img\insa-3-kapak.jpg",            'insa-3',          380, 563, 0),
  @("$img\foto\okuma-salonu.jpg",       'okuma-salonu',   1200, 500, 0)
)
foreach ($f in $fotolar) {
  $kaynak, $ad, $W, $H, $kar = $f
  $src = [System.Drawing.Image]::FromFile($kaynak)
  $hedefOran = $W / $H; $oran = $src.Width / $src.Height
  if ($oran -gt $hedefOran) { $cw = [int]($src.Height * $hedefOran); $r = New-Object System.Drawing.Rectangle ([int](($src.Width-$cw)/2)), 0, $cw, $src.Height }
  else { $ch = [int]($src.Width / $hedefOran); $r = New-Object System.Drawing.Rectangle 0, ([int](($src.Height-$ch)/2)), $src.Width, $ch }
  $bm = New-Object System.Drawing.Bitmap $W, $H
  $g = [System.Drawing.Graphics]::FromImage($bm)
  $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'
  $g.DrawImage($src, (New-Object System.Drawing.Rectangle 0, 0, $W, $H), $r, [System.Drawing.GraphicsUnit]::Pixel)
  if ($kar -gt 0) { $fr = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb($kar, 8, 31, 59)); $g.FillRectangle($fr, 0, 0, $W, $H); $fr.Dispose() }
  $yol = Join-Path $cikti "$ad.jpg"; $bm.Save($yol, $jpg, $ep)
  $g.Dispose(); $bm.Dispose(); $src.Dispose()
  "{0,-20} {1}x{2}  {3:N0} KB" -f "$ad.jpg", $W, $H, ((Get-Item $yol).Length / 1KB)
}

# --- PNG: Chrome ile şeffaf zeminli 2x çizim (Chrome stderr'e uyarı yazar; durdurmasın) ---
$ErrorActionPreference = 'Continue'
$chrome = @('C:\Program Files\Google\Chrome\Application\chrome.exe','C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1
$gecici = Join-Path $env:TEMP 'sdm-bulten-png'; New-Item -ItemType Directory -Force $gecici | Out-Null
$imgUrl = ([Uri]$img).AbsoluteUri
$ikon = @{
  youtube   = '<path fill="#fff" d="M23 7.2a3 3 0 0 0-2.1-2.1C19 4.6 12 4.6 12 4.6s-7 0-8.9.5A3 3 0 0 0 1 7.2 31 31 0 0 0 .5 12 31 31 0 0 0 1 16.8a3 3 0 0 0 2.1 2.1c1.9.5 8.9.5 8.9.5s7 0 8.9-.5a3 3 0 0 0 2.1-2.1 31 31 0 0 0 .5-4.8 31 31 0 0 0-.5-4.8zM9.75 15.02V8.98L15.5 12l-5.75 3.02z"/>'
  instagram = '<rect x="3" y="3" width="18" height="18" rx="5" fill="none" stroke="#fff" stroke-width="2"/><circle cx="12" cy="12" r="4.2" fill="none" stroke="#fff" stroke-width="2"/><circle cx="17.4" cy="6.6" r="1.25" fill="#fff"/>'
  x         = '<path fill="#fff" d="M17.8 3h3.1l-6.8 7.8L22 21h-6.2l-4.9-6.4L5.3 21H2.2l7.3-8.3L1.9 3h6.4l4.4 5.8L17.8 3zm-1.1 16.2h1.7L7.4 4.7H5.6l11.1 14.5z"/>'
}
$pngler = [ordered]@{
  'logo-yatay'       = @(240, 93, "<img src='$imgUrl/sdm-logo-yatay.svg' style='width:240px;height:93px;display:block'>")
  'logo-yatay-beyaz' = @(180, 70, "<img src='$imgUrl/sdm-logo-yatay-beyaz.svg' style='width:180px;height:70px;display:block'>")
  'cicek'            = @(36, 36, "<img src='$imgUrl/sdm-cicek.svg' style='width:36px;height:36px;display:block'>")
}
foreach ($k in $ikon.Keys) {
  $pngler["ikon-$k"] = @(36, 36, "<div style='width:34px;height:34px;border:1px solid rgba(255,255,255,.55);border-radius:50%;display:flex;align-items:center;justify-content:center'><svg width='16' height='16' viewBox='0 0 24 24'>$($ikon[$k])</svg></div>")
}
foreach ($ad in $pngler.Keys) {
  $w, $h, $govde = $pngler[$ad]
  $html = Join-Path $gecici "$ad.html"
  Set-Content -LiteralPath $html -Encoding utf8 -Value "<!doctype html><html><head><meta charset='utf-8'><style>html,body{margin:0;background:transparent;overflow:hidden}</style></head><body>$govde</body></html>"
  $yol = Join-Path $cikti "$ad.png"
  & $chrome --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files --default-background-color=00000000 --force-device-scale-factor=2 `
    --user-data-dir="$gecici\profil" --window-size="$w,$h" --screenshot="$yol" ([Uri]$html).AbsoluteUri 2>$null | Out-Null
  $b = [System.Drawing.Image]::FromFile($yol); "{0,-20} {1}x{2}" -f "$ad.png", $b.Width, $b.Height; $b.Dispose()
}
