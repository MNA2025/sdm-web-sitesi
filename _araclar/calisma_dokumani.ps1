# Çalışma dökümanını günceller: önce ekran görüntüleri, sonra InDesign dosyası.
# Gerekli: yerel sunucu (python -m http.server 8765 -d site) ve InDesign.
& (Join-Path $PSScriptRoot 'ekran.ps1')
$id = New-Object -ComObject InDesign.Application
$id.DoScript((Join-Path $PSScriptRoot 'calisma_dokumani.jsx'), 1246973031)
