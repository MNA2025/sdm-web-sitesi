# Sultanbeyli Düşünce Merkezi — web görsellerini kaynak dosyalardan üretir.
# Çalıştırma:  powershell -ExecutionPolicy Bypass -File _araclar\gorseller.ps1
# Kaynaklar değişmez; çıktılar assets/img/foto ve assets/img/eser altına yazılır.
# Satır biçimi: kaynak, çıktı adı, genişlikler, kırpma
#   kırpma: "" = yok | "o:4:5" = ortadan en-boy oranı | "f:x0,y0,x1,y1" = kesir olarak bölge

Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'
$site  = Split-Path $PSScriptRoot -Parent
$foto  = 'H:\MNA 2026\00 MNA 2026 İŞLER\2026-07-29 SULTANBEYLİ BEL_Düşünce Merkezi logo\2026-11-11 Fotoğraflar'
$guncel= Join-Path $foto 'DÜŞÜNCE MERKEZİ GÜNCEL FOTO'
$ida   = 'H:\İDA Package\4bs_MNA_İLEM_İslamDüşünceAtlası_1\4bs_MNA_İLEM_İslamDüşünceAtlası_1_1 GirişYazıları Folder\Links'

$iyc   = 'H:\MNA 2026\00 MNA 2026 İŞLER\2025-01-31 İlim Yayma Hafıza Kitabı'
$iycA  = "$iyc\2026-03-24 EK Foto\Fotoğraf Arşivi 15 Eylül 2025"

$web   = Split-Path $site -Parent   # .../2026-11-05 WEB Sitesi
$liste = @(
  # --- İhtisas Halkaları (koordinatör dokümanı "SDM- WEB SİTESİ.docx"; görselin alttaki yazısı kırpıldı) ---
  @("$web\Web varlıkları\Koordinatör\ihtisas-halkalari-salon.png", 'foto/ihtisas-salon', @(1672,900), 'f:0,0,1,0.765'),
  # --- Düşünce Gündemi (koordinatör dokümanı "WEB -2.docx", 2026-11-27; görseller Web varlıkları/Koordinatör'e çıkarıldı) ---
  @("$web\Web varlıkları\Koordinatör\dusunce-gundemi-1.png", 'program/dusunce-gundemi',       @(1383,800), ''),
  @("$web\Web varlıkları\Koordinatör\dusunce-gundemi-2.png", 'program/dusunce-gundemi-ornek', @(1672,900), ''),
  # --- Haber: İnşa yayın kurulu toplantısı (2026-11-27 Siteye ek) ---
  @("$web\2026-11-27 Siteye ek\WhatsApp Image 2026-11-27 at 16.02.002.jpeg", 'haber/insa-kurul-masa',  @(1280,800), ''),
  @("$web\2026-11-27 Siteye ek\WhatsApp Image 2026-11-27 at 16.02.001.jpeg", 'haber/insa-kurul-teras', @(1280,800), ''),
  @("$web\2026-11-27 Siteye ek\WhatsApp Image 2026-11-27 at 16.02.00.jpeg",  'haber/insa-kurul-yakin', @(1600,800), ''),
  # --- İstanbulensis (Wikimedia Commons, Motohiro Sunouchi, CC BY 4.0; 3840 px küçük kopya indirildi 2026-11-29) ---
  @("$web\Web varlıkları\Istanbulensis-Commons\istanbulensis-sunouchi-182755.jpg", 'foto/istanbulensis-acik', @(2400,1200), ''),
  @("$web\Web varlıkları\Istanbulensis-Commons\istanbulensis-sunouchi-183026.jpg", 'foto/istanbulensis-dikey', @(1200,700), ''),
  # --- Başkan (sultanbeyli.bel.tr) ---
  @("$web\calismalar-hizlandi-haber-6-scaled.jpeg", 'baskan/portre',  @(1000,600), 'f:0.20,0.08,0.76,0.854'),
  @("$web\ali-tombas-detay.jpeg",                   'baskan/bayrak',  @(1140),     ''),

  # --- Dr. İsmail Niyazi Kurtulmuş (Hatıradan Hafızaya, İYC arşivi / aile arşivi) ---
  @("$iyc\AI Restorasyonları\ismail niyazi kurtulmuş.png",           'kurtulmus/portre',       @(900),       'o:900:1233'),
  @("$iycA\Numan Kurtulmuş\ismail niyazi kurtulmuş 002.jpg",          'kurtulmus/dolmabahce',   @(1600,800),  ''),
  @("$iycA\ismail niyazi kurtulmuş 008.jpg",                          'kurtulmus/gursel-1960',  @(1400,700),  ''),
  @("$iycA\M. Emin Saraç\İsmail Niyazi Kurtulmuş ve M. Emin Saraç.jpg",'kurtulmus/ogretmenler', @(1600,800),  ''),
  @("$iyc\AI Restorasyonları\Dr. İsmail Niyazi Kurtulmuş, Nazif Çelebi, Abdulkadir Çavuşoğlu, Yusuf Türel.jpeg", 'kurtulmus/yonetim-kurulu', @(1800,900), ''),
  @("$iycA\Emin Işık\İlim Yayma Cemiyeti Yönetim Kurulu Toplantısı Yusuf Türel İsmail Niyazi Kurtulmuş.JPEG", 'kurtulmus/toplanti', @(1400,700), ''),
  @("$iycA\ismail niyazi kurtulmuş 001.jpg",                          'kurtulmus/okul-girisi',  @(1800,900),  ''),
  @("$iycA\ismail niyazi kurtulmuş 037_2.jpg",                        'kurtulmus/diploma-lise', @(1400,700),  ''),
  @("$iycA\Numan Kurtulmuş\ismail niyazi kurtulmuş 026 (2).jpg",      'kurtulmus/diploma-imam-hatip', @(1400,700), ''),

  # --- Mekân fotoğrafları (Kasım 2026 çekimi) ---
  @("$foto\Dusunce-Merkezi.png",              'foto/cephe-kemer',        @(2400,1200), 'o:16:9'),
  @("$guncel\DSC00037.JPG",                   'foto/kemer-orman',        @(2000,1000), ''),
  @("$guncel\DJI_20261110211944_0005_D.JPG",  'foto/cephe-aksam',        @(2000,1000), ''),
  @("$guncel\DSC00010.JPG",                   'foto/giris-yolu',         @(1600,800),  ''),
  @("$guncel\DSC00032.JPG",                   'foto/yan-cephe',          @(1600,800),  ''),
  @("$foto\DSC00121.JPG",                     'foto/tabela',             @(1600,800),  ''),
  @("$guncel\DSC00017.JPG",                   'foto/okuma-salonu',       @(2000,1000), ''),
  @("$foto\DSC00126.JPG",                     'foto/okuma-kosesi',       @(1600,800),  ''),
  @("$guncel\DSC00026.JPG",                   'foto/toplanti-salonu-ust',@(1600,800),  ''),
  @("$foto\DSC00127.JPG",                     'foto/toplanti-salonu',    @(1600,800),  ''),
  @("$guncel\DSC00030.JPG",                   'foto/ic-mekan',           @(1600,800),  ''),
  # --- Eserler (ana sayfa INDD'deki seçim; kırpmalar INDD çerçevelerinden) ---
  @("$ida\Copyright_The-David-Collection_Copenhagen_94-2006_fol-130verso_photo-Pernille-Klemp+.jpg", 'eser/minyatur-meclis', @(2400,1200), 'f:0.084,0.412,0.859,0.676'),
  @("$ida\13. yy. suriye bölgesine ait bir matara, British museum-gigapixel.jpg", 'eser/matara', @(720), 'f:0.072,0.043,0.905,0.922'),
  @("$ida\14. yy.'a ait bir anadolu kilimi, The Met..jpg",                        'eser/kilim',  @(720), 'f:0.104,0.061,0.896,0.875'),
  @("$ida\T.G., giriş yazısı görsel -1 K1.2_-20a-b-1993_-Plaketter-med-Allahs-navne.jpg", 'eser/plaket', @(720), 'f:0.009,0.069,0.523,0.890')
)

$jpg = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' }
$ep  = New-Object System.Drawing.Imaging.EncoderParameters 1
$ep.Param[0] = New-Object System.Drawing.Imaging.EncoderParameter ([System.Drawing.Imaging.Encoder]::Quality), 82L

foreach ($s in $liste) {
  $kaynak, $ad, $genislikler, $kirp = $s
  if (-not (Test-Path -LiteralPath $kaynak)) { Write-Warning "Yok: $kaynak"; continue }
  $img = [System.Drawing.Image]::FromFile($kaynak)
  # EXIF yönü (0x0112)
  if ($img.PropertyIdList -contains 274) {
    switch ([int]$img.GetPropertyItem(274).Value[0]) { 3 {$img.RotateFlip('Rotate180FlipNone')} 6 {$img.RotateFlip('Rotate90FlipNone')} 8 {$img.RotateFlip('Rotate270FlipNone')} }
  }
  $W = $img.Width; $H = $img.Height
  $r = New-Object System.Drawing.Rectangle 0, 0, $W, $H
  if ($kirp -like 'f:*') {
    $f = $kirp.Substring(2).Split(',') | ForEach-Object { [double]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) }
    $r = New-Object System.Drawing.Rectangle ([int]($f[0]*$W)), ([int]($f[1]*$H)), ([int](($f[2]-$f[0])*$W)), ([int](($f[3]-$f[1])*$H))
  } elseif ($kirp -like 'o:*') {
    $o = $kirp.Substring(2).Split(':'); $hedef = [double]$o[0] / [double]$o[1]
    if ($W / $H -gt $hedef) { $w2 = [int]($H * $hedef); $r = New-Object System.Drawing.Rectangle ([int](($W-$w2)/2)), 0, $w2, $H }
    else { $h2 = [int]($W / $hedef); $r = New-Object System.Drawing.Rectangle 0, ([int](($H-$h2)/2)), $W, $h2 }
  }
  foreach ($gw in $genislikler) {
    $gw = [Math]::Min($gw, $r.Width)
    $gh = [int]([Math]::Round($r.Height * $gw / $r.Width))
    $bm = New-Object System.Drawing.Bitmap $gw, $gh
    $g = [System.Drawing.Graphics]::FromImage($bm)
    $g.InterpolationMode = 'HighQualityBicubic'; $g.PixelOffsetMode = 'HighQuality'; $g.CompositingQuality = 'HighQuality'
    $g.DrawImage($img, (New-Object System.Drawing.Rectangle 0, 0, $gw, $gh), $r, [System.Drawing.GraphicsUnit]::Pixel)
    $ek = if ($genislikler.Count -gt 1 -and $gw -ne $genislikler[0]) { "-$gw" } else { '' }
    $hedefDosya = Join-Path $site "assets\img\$ad$ek.jpg"
    New-Item -ItemType Directory -Force (Split-Path $hedefDosya) | Out-Null
    $bm.Save($hedefDosya, $jpg, $ep)
    $g.Dispose(); $bm.Dispose()
    "{0,-34} {1}x{2}  {3:N0} KB" -f "$ad$ek.jpg", $gw, $gh, ((Get-Item $hedefDosya).Length / 1KB)
  }
  $img.Dispose()
}
