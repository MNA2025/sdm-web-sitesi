"""Sultanbeyli Düşünce Merkezi — sayfa üretici.

_kaynak/sayfalar/*.html dosyalarının başındaki künye yorumunu okur,
_kaynak/parcalar/ust.html ve alt.html ile birleştirip site köküne yazar.

Künye örneği (dosyanın ilk satırı):
<!-- baslik: Hakkımızda | aciklama: ... | aktif: hakkimizda -->

Çalıştırma:  python _araclar/olustur.py
"""
import re, pathlib

KOK = pathlib.Path(__file__).resolve().parent.parent
KAYNAK = KOK / '_kaynak'
ust = (KAYNAK / 'parcalar' / 'ust.html').read_text(encoding='utf-8')
alt = (KAYNAK / 'parcalar' / 'alt.html').read_text(encoding='utf-8')

for sayfa in sorted((KAYNAK / 'sayfalar').glob('*.html')):
    metin = sayfa.read_text(encoding='utf-8')
    m = re.match(r'<!--(.*?)-->\s*', metin, re.S)
    kunye = {}
    if m:
        for parca in m.group(1).split('|'):
            if ':' in parca:
                k, v = parca.split(':', 1)
                kunye[k.strip()] = v.strip()
        metin = metin[m.end():]
    baslik = kunye.get('baslik', '')
    tam_baslik = 'Sultanbeyli Düşünce Merkezi' if not baslik else f'{baslik} · Sultanbeyli Düşünce Merkezi'
    bas = ust.replace('{{BASLIK}}', tam_baslik).replace('{{ACIKLAMA}}', kunye.get('aciklama', ''))
    aktif = kunye.get('aktif', '')
    if aktif:
        # Ana menüde etkin sayfayı işaretle
        bas = bas.replace(f'data-sayfa="{aktif}"', f'data-sayfa="{aktif}" aria-current="page"')
    cikti = bas + metin.rstrip() + '\n' + alt
    (KOK / sayfa.name).write_text(cikti, encoding='utf-8', newline='\n')
    print('yazıldı:', sayfa.name)
