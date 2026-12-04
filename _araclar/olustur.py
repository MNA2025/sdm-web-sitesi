"""Sultanbeyli Düşünce Merkezi — sayfa üretici.

_kaynak/sayfalar/*.html dosyalarının başındaki künye yorumunu okur,
_kaynak/parcalar/ust.html ve alt.html ile birleştirip site köküne yazar.

Künye örneği (dosyanın ilk satırı):
<!-- baslik: Hakkımızda | aciklama: ... | aktif: hakkimizda -->

İhtisas Halkaları: _kaynak/veri/halkalar.json okunur;
  {{HALKA_KARTLARI}}  → dönem kartları (ihtisas-halkalari.html)
  {{HALKA_BAG:slug}}  → ilgili halka sayfasına bağlantı
  halka-<slug>.html   → her halka için ayrıntı sayfası

Çalıştırma:  python _araclar/olustur.py
"""
import re, json, pathlib, datetime
from html import escape

KOK = pathlib.Path(__file__).resolve().parent.parent
KAYNAK = KOK / '_kaynak'
ust = (KAYNAK / 'parcalar' / 'ust.html').read_text(encoding='utf-8')
alt = (KAYNAK / 'parcalar' / 'alt.html').read_text(encoding='utf-8')

AYLAR = ['Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran', 'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık']
GUNLER = ['Pazartesi', 'Salı', 'Çarşamba', 'Perşembe', 'Cuma', 'Cumartesi', 'Pazar']


def sayfa_yaz(ad, govde, baslik='', aciklama='', aktif=''):
    tam_baslik = 'Sultanbeyli Düşünce Merkezi' if not baslik else f'{baslik} · Sultanbeyli Düşünce Merkezi'
    bas = ust.replace('{{BASLIK}}', tam_baslik).replace('{{ACIKLAMA}}', aciklama)
    if aktif:
        # Ana menüde etkin sayfayı işaretle
        bas = bas.replace(f'data-sayfa="{aktif}"', f'data-sayfa="{aktif}" aria-current="page"')
    (KOK / ad).write_text(bas + govde.rstrip() + '\n' + alt, encoding='utf-8', newline='\n')
    print('yazıldı:', ad)


# ---------------------------------------------------------------------------
# İhtisas Halkaları verisi
# ---------------------------------------------------------------------------
VERI = json.loads((KAYNAK / 'veri' / 'halkalar.json').read_text(encoding='utf-8'))
HALKALAR = VERI['halkalar']
for h in HALKALAR:
    b = datetime.date.fromisoformat(h['baslangic'])
    h['_b'] = b
    h['_s'] = b + datetime.timedelta(weeks=h['hafta'] - 1)
    h['_gun'] = GUNLER[b.weekday()]


def tarih(d, yil=True):
    return f'{d.day} {AYLAR[d.month - 1]}' + (f' {d.year}' if yil else '')


def tarih_araligi(h):
    b, s = h['_b'], h['_s']
    return f'{tarih(b, b.year != s.year)}–{tarih(s)}'


def yurutucu(h):
    return escape(h['yurutucu']) if h['yurutucu'] else '<span class="hk-bos">Yürütücü belirlenecek</span>'


def rozet(h):
    b = h['_b']
    return f'<span class="hk-rozet"><b>{b.day}</b><span>{AYLAR[b.month - 1][:3]} {b.year}</span></span>'


def afis(h, sinif, yukleme=True):
    """Afiş görseli varsa onu, yoksa SDM kimliğinde tipografik kart."""
    lazy = ' loading="lazy"' if yukleme else ''
    if h['afis']:
        return (f'<figure class="{sinif}">{rozet(h)}<img src="assets/img/halka/{escape(h["afis"])}" '
                f'alt="{escape(h["baslik"])} afişi" width="800" height="1000"{lazy}></figure>')
    yur = escape(h['yurutucu']) if h['yurutucu'] else 'Yürütücü belirlenecek'
    return (f'<figure class="{sinif} hk-tipo" aria-hidden="true">{rozet(h)}'
            f'<img class="hk-tipo-cicek" src="assets/img/sdm-cicek.svg" alt="" width="40" height="40">'
            f'<span class="hk-tipo-ust">İhtisas Halkaları</span>'
            f'<span class="hk-tipo-alan">{escape(h["alan"])}</span>'
            f'<span class="hk-tipo-alt">{yur}<br>{h["_gun"]} · {h["saat"]}</span></figure>')


def kayit_dugmesi(h, sinif=''):
    if h['ulak']:
        return (f'<a class="dugme dugme--sari ok {sinif}" href="{escape(h["ulak"])}" target="_blank" rel="noopener">'
                f'Kayıt Ol</a>')
    return f'<span class="dugme dugme--pasif {sinif}" aria-disabled="true">Kayıt yakında açılacak</span>'


def kart(h):
    return f'''        <article class="hk-kart">
          <a href="halka-{h['slug']}.html">
            {afis(h, 'hk-kart-afis')}
            <p class="etiket">{escape(h['alan'])}</p>
            <h3>{escape(h['baslik'])}</h3>
            <p class="hk-kart-kisi">{yurutucu(h)}</p>
            <p class="hk-kart-bilgi">{tarih_araligi(h)}<br>Her {h['_gun'].lower()} · {h['saat']}</p>
          </a>
        </article>'''


def kartlar_html():
    uyari = ('\n      <p class="hk-taslak">Taslak: yürütücüler, tarihler ve saatler koordinatörden bekleniyor; '
             'kayıtlar ulakBELL başvuru formları hazırlanınca açılacak.</p>') if VERI['taslak'] else ''
    return (f'''<section class="bolum hk-donem" id="donem-programi" aria-labelledby="dp-bas">
    <div class="kap">
      <div class="bolum-bas"><div><p class="etiket">Dönem programı</p><h2 id="dp-bas">{escape(VERI['donem'])} halkaları</h2></div></div>{uyari}
      <div class="hk-kartlar">
''' + '\n'.join(kart(h) for h in HALKALAR) + '''
      </div>
    </div>
  </section>''')


def halka_sayfasi(h):
    s = h['slug']
    baglam = '\n'.join(f'        <p>{escape(p)}</p>' for p in h['baglam'])
    kosul = '\n'.join(f'          <li>{escape(k)}</li>' for k in VERI['kayit_kosullari'])
    taslak = ('\n      <p class="hk-taslak">Taslak: yürütücü, tarih ve saat bilgileri koordinatör onayından sonra '
              'kesinleşecek.</p>') if VERI['taslak'] else ''
    digerleri = [d for d in HALKALAR if d is not h]
    diger = '\n'.join(
        f'        <li><a href="halka-{d["slug"]}.html"><span class="etiket">{tarih(d["_b"], False)} · {d["_gun"]}</span>'
        f'{escape(d["baslik"])}</a></li>' for d in digerleri)
    ulak_not = ('Kayıt formu Sultanbeyli Belediyesi’nin ulakBELL sisteminde yeni sekmede açılır.'
                if h['ulak'] else 'Başvuru formu hazırlandığında bu düğme etkinleşecek.')
    govde = f'''<main id="icerik" class="hkd">

  <header class="sayfa-bas hkd-bas">
    <div class="kap">
      <nav class="iz" aria-label="Konum"><a href="index.html">Ana sayfa</a><span>/</span><a href="ihtisas-halkalari.html">İhtisas Halkaları</a><span>/</span><span aria-current="page">{escape(h['alan'])}</span></nav>
      <p class="etiket">İhtisas Halkaları · {escape(VERI['donem'])}</p>
      <h1>{escape(h['baslik'])}</h1>
      <p class="hkd-kisi">{yurutucu(h)}</p>
    </div>
  </header>

  <div class="kap hkd-ic">
    <article class="hkd-ana">
      {afis(h, 'hkd-afis', False)}{taslak}

      <section aria-labelledby="hb-bas">
        <h2 id="hb-bas">Halka hakkında</h2>
{baglam}
        <p><a class="bag" href="ihtisas-halkalari.html#{s}">{escape(h['alan'])} alanı ve diğer halkalar</a></p>
      </section>

      <section aria-labelledby="pr-bas">
        <h2 id="pr-bas">Program</h2>
        <ul class="hkd-program">
          <li><span>Başlangıç</span>{tarih(h['_b'])}, {h['_gun']}</li>
          <li><span>Bitiş</span>{tarih(h['_s'])}</li>
          <li><span>Buluşmalar</span>Her {h['_gun'].lower()}, {h['saat']} · {h['hafta']} hafta</li>
          <li><span>Okuma listesi</span>Yürütücü tarafından ilk buluşmadan önce paylaşılacak</li>
        </ul>
      </section>

      <section aria-labelledby="kk-bas">
        <h2 id="kk-bas">Katılım ve kayıt</h2>
        <ul class="hkd-kosul">
{kosul}
        </ul>
      </section>
    </article>

    <aside class="hkd-yan" aria-label="Halka bilgileri ve kayıt">
      <div class="hkd-kutu">
        <p class="etiket">{escape(h['alan'])}</p>
        <dl>
          <div><dt>Yürütücü</dt><dd>{yurutucu(h)}</dd></div>
          <div><dt>Dönem</dt><dd>{escape(VERI['donem'])}</dd></div>
          <div><dt>Tarihler</dt><dd>{tarih_araligi(h)}</dd></div>
          <div><dt>Gün ve saat</dt><dd>Her {h['_gun'].lower()} · {h['saat']}</dd></div>
          <div><dt>Yer</dt><dd>{escape(VERI['yer'])}</dd></div>
          <div><dt>Kontenjan</dt><dd>{h['kontenjan']} kişi</dd></div>
        </dl>
        {kayit_dugmesi(h, 'hkd-kayit')}
        <p class="hkd-not">{ulak_not}</p>
      </div>
    </aside>
  </div>

  <section class="hkd-diger" aria-labelledby="dh-bas">
    <div class="kap">
      <h2 id="dh-bas" class="etiket">Bu dönemin diğer halkaları</h2>
      <ul>
{diger}
      </ul>
      <a class="bag" href="ihtisas-halkalari.html#donem-programi">← Tüm halkalar</a>
    </div>
  </section>

</main>'''
    aciklama = (f'Sultanbeyli Düşünce Merkezi İhtisas Halkaları, {VERI["donem"]}: {h["baslik"]}. '
                f'{tarih_araligi(h)}, her {h["_gun"].lower()} {h["saat"]}.')
    sayfa_yaz(f'halka-{s}.html', govde, h['baslik'], aciklama, 'ihtisas')


# ---------------------------------------------------------------------------
# Sayfalar
# ---------------------------------------------------------------------------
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
    metin = metin.replace('{{HALKA_KARTLARI}}', kartlar_html())
    metin = re.sub(r'\{\{HALKA_BAG:([a-z-]+)\}\}',
                   lambda m: f'<a class="bag hk-bag" href="halka-{m.group(1)}.html">{escape(VERI["donem_kisa"])} halkası ve kayıt</a>',
                   metin)
    sayfa_yaz(sayfa.name, metin, kunye.get('baslik', ''), kunye.get('aciklama', ''), kunye.get('aktif', ''))

for h in HALKALAR:
    halka_sayfasi(h)
