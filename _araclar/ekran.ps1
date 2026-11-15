# Sayfaların tam boy ekran görüntülerini alır (çalışma dökümanı için).
# Önce yerel sunucu:  python -m http.server 8765 -d site
# Çalıştırma:  powershell -ExecutionPolicy Bypass -File _araclar\ekran.ps1 [-Genislik 1440]
param([int]$Genislik = 1440, [string]$Sunucu = 'http://127.0.0.1:8765')
Add-Type -AssemblyName System.Drawing
$site  = Split-Path $PSScriptRoot -Parent
$cikti = Join-Path (Split-Path $site -Parent) 'Çalışma Dökümanı\ekran'
New-Item -ItemType Directory -Force $cikti | Out-Null
$chrome = @('C:\Program Files\Google\Chrome\Application\chrome.exe','C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1
$profil = Join-Path $env:TEMP 'sdm-ekran-profil'
$sayfalar = Get-ChildItem -Path (Join-Path $site '_kaynak\sayfalar') -Filter *.html | ForEach-Object { $_.BaseName }

foreach ($s in $sayfalar) {
  $ham = Join-Path $cikti "$s-ham.png"
  $hedef = Join-Path $cikti "$s-$Genislik.png"
  & $chrome --headless=new --disable-gpu --hide-scrollbars --user-data-dir="$profil" --force-device-scale-factor=1 `
     --window-size="$Genislik,14000" --virtual-time-budget=8000 --screenshot="$ham" "$Sunucu/$s.html" 2>$null | Out-Null
  Start-Sleep -Milliseconds 300
  # Sayfa sonrası boş alanı kırp: alttan, en alttaki satırla aynı renkteki satırları at
  $bm = [System.Drawing.Bitmap]::FromFile($ham)
  $zemin = $bm.GetPixel(5, $bm.Height - 1); $y = $bm.Height - 1
  while ($y -gt 0) {
    $ayni = $true
    foreach ($x in 5, [int]($bm.Width/3), [int]($bm.Width/2), [int]($bm.Width*0.8)) { if ($bm.GetPixel($x, $y).ToArgb() -ne $zemin.ToArgb()) { $ayni = $false; break } }
    if (-not $ayni) { break }; $y -= 4
  }
  $yuk = [Math]::Min($bm.Height, $y + 8)
  $kes = $bm.Clone((New-Object System.Drawing.Rectangle 0, 0, $bm.Width, $yuk), $bm.PixelFormat)
  $bm.Dispose(); $kes.Save($hedef, [System.Drawing.Imaging.ImageFormat]::Png); $kes.Dispose()
  Remove-Item $ham
  "{0,-28} {1}x{2}" -f $s, $Genislik, $yuk
}
