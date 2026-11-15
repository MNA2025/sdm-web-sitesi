# İnşa dergisi PDF'lerini yayın klasörlerinden siteye kopyalar: assets/pdf/insa/
# Çalıştırma:  powershell -ExecutionPolicy Bypass -File _araclar\pdfler.ps1
# PDF'ler büyük olduğu için (~110 MB) Git'e girmez (.gitignore); yayına yüklemeden önce bu araç çalıştırılır.
# Kaynak: her sayının WEB klasörü (2. sayının makale PDF'leri WEB'de olmadığı için yalnızca tam sayı).
$ErrorActionPreference = 'Stop'
$site = Split-Path $PSScriptRoot -Parent
$hedef = Join-Path $site 'assets\pdf\insa'
New-Item -ItemType Directory -Force $hedef | Out-Null
$b  = 'H:\MNA 2024\00 MNA 2024 İŞLER\03 SULTANBEYLİ BEL'
$s1 = "$b\2024-01-01 İnşa Sayı 1\WEB"
$m1 = "$s1\İnşa sayı 1_Makaleler PDF\MNA_SULTANBEYLİ BEL_İnşa 1_"
$s2 = "$b\2024-03-26 İnşa Sayı 2\WEB"
$s3 = "$b\2026-07-25 İnşa Sayı 3\WEB"
$m3 = "$s3\MNA_SULTANBEYLİ BEL_İnşa 3-"

$liste = [ordered]@{
  'insa-1.pdf'                          = "$s1\İnşa sayı 1_Dergi PDF\MNA_SULTANBEYLİ BEL_İnşa 1 WEB.pdf"
  'insa-1-turker.pdf'                   = "${m1}Ömer Türker WEB.pdf"
  'insa-1-ozturk.pdf'                   = "${m1}Özkan Öztürk WEB.pdf"
  'insa-1-midilli.pdf'                  = "${m1}Muhammet Enes Midilli WEB.pdf"
  'insa-1-kupeli.pdf'                   = "${m1}Gülnihal Küpeli WEB.pdf"
  'insa-1-yildiz.pdf'                   = "${m1}Aşkın Yıldız WEB.pdf"
  'insa-1-gurulkan.pdf'                 = "${m1}Kemal Gurulkan WEB.pdf"
  'insa-1-aydinli.pdf'                  = "${m1}Osman Aydınlı WEB.pdf"
  'insa-1-adiguzel.pdf'                 = "${m1}C Ersin Adıgüzel WEB.pdf"
  'insa-1-koroglu.pdf'                  = "${m1}Ahmet Köroğlu WEB.pdf"
  'insa-2.pdf'                          = "$s2\MNA_SULTANBEYLİ BEL_İnşa 2.pdf"
  'insa-3.pdf'                          = "$s3\MNA_SULTANBEYLİ BEL_İnşa 3.pdf"
  'insa-3-dogu.pdf'                     = "${m3}1_Salih Doğru.pdf"
  'insa-3-mete.pdf'                     = "${m3}2_Serra Nur Mete.pdf"
  'insa-3-karakas.pdf'                  = "${m3}3_Ayşe Karakaş.pdf"
  'insa-3-kapucu-yavuz-atmaca-can.pdf'  = "${m3}4_Ayşe Kapucu Yavuz ve Aynur Atmaca Can.pdf"
  'insa-3-genim.pdf'                    = "${m3}5_Sinan Genim.pdf"
  'insa-3-kudus-suyolu.pdf'             = "${m3}6_Transliterasyon.pdf"
  'insa-3-bilgili.pdf'                  = "${m3}7_Ahmet Emre Bilgili.pdf"
  'insa-3-ozkaya.pdf'                   = "${m3}8_A. Sefa Özkaya.pdf"
}
foreach ($ad in $liste.Keys) {
  $k = $liste[$ad]
  if (-not (Test-Path -LiteralPath $k)) { Write-Warning "Yok: $k"; continue }
  Copy-Item -LiteralPath $k -Destination (Join-Path $hedef $ad) -Force
  "{0,-38} {1,7:N1} MB" -f $ad, ((Get-Item -LiteralPath $k).Length / 1MB)
}
