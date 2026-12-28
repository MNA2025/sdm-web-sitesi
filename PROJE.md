# Dr. İsmail Niyazi Kurtulmuş Sultanbeyli Düşünce Merkezi — Web Sitesi

Sultanbeyli Belediyesi bünyesindeki Düşünce Merkezi (SDM) için kurumsal web sitesi.
Hedef: tasarımı tamamlamak, tüm sayfaları gerçek içerikle üretmek ve yayına almak.

## Çalışma düzeni

```
2026-11-05 WEB Sitesi/
├─ SDM Ana Sayfa.indd            Kullanıcının tasarım kökü (2026-11-06) — ana sayfa bu düzende
├─ Çalışma Dökümanı/
│  ├─ SDM Web Çalışma Dökümanı.indd   Her web sayfası bir InDesign sayfası (1440 px = 1440 pt)
│  └─ ekran/                    Tam boy ekran görüntüleri (otomatik)
└─ site/                        Yayına gidecek site (Git deposu)
   ├─ _kaynak/parcalar/         ust.html (baş, menü) · alt.html (alt bilgi) — tek yerden
   ├─ _kaynak/sayfalar/         Sayfa gövdeleri; ilk satırda künye yorumu
   ├─ _araclar/                 olustur.py · gorseller.ps1 · ekran.ps1 · calisma_dokumani.ps1/.jsx
   ├─ assets/                   css, js, fonts, img (foto/, eser/, kurtulmus/)
   └─ *.html                    ÜRETİLMİŞ sayfalar — elle düzenlenmez
```

`_kaynak/` ve `_araclar/` yayına yüklenmez.

### Revizyon döngüsü

1. Metin/düzen değişikliği → `_kaynak/` altında; stil → `assets/css/style.css`
2. `python _araclar/olustur.py` → kökteki sayfalar üretilir
3. Görsel seçimi değiştiyse → `powershell -File _araclar/gorseller.ps1`;
   İnşa PDF'leri → `powershell -File _araclar/pdfler.ps1` (`assets/pdf/` ~100 MB; 2026-12-02'den beri Git'te — GitHub deposu developer için)
4. Çalışma dökümanını tazele → yerel sunucu açıkken `powershell -File _araclar/calisma_dokumani.ps1`
   (ekran görüntülerini yeniler, INDD'de görselleri değiştirir; **Revizyon notları** katmanına dokunmaz)
5. Önizleme: `python -m http.server 8765 -d site` → http://127.0.0.1:8765 (yalnızca bu bilgisayarda açılır)
6. Paylaşım PDF'i: `_araclar/pdf_onizleme.jsx` (InDesign) → `SDM Web Sitesi Önizleme <tarih>.pdf`
   (Revizyon notları katmanı PDF'e girmez). Sonraki aşama: şifreli, arama motorlarına kapalı test adresi.
7. Git commit

Kullanıcı revizyonlarını INDD çalışma dökümanında "Revizyon notları" katmanına işaretleyebilir
ya da `SDM Ana Sayfa.indd` gibi kendi tasarım dosyasında yapıp gösterebilir.

## Kimlik

- Renkler (logo PDF'inden): lacivert `#104076` (PANTONE 295 C), koyu `#0b2d54`, gece `#081f3b`,
  sarı `#f9a720` (PANTONE 137 C), kâğıt `#faf7f1` / `#f2ede3`.
- Yazı: INDD'de metin Adobe Aldine, logo yazısı IvyPresto Display. Web'de Adobe Fonts kiti
  eklenene kadar Crimson Pro + Archivo (yerel). **Adobe Aldine'in web kitinde olup olmadığı kontrol edilecek.**
- Logo: İstanbulensis (Crocus olivieri) merkezli amblem; yatay logo (lacivert / beyaz).

## Sayfa durumu

| Sayfa | Dosya | Durum |
|---|---|---|
| Ana sayfa | `index.html` | INDD düzeni: ortalanmış logo, menü + sosyal ikonlar, minyatür vitrin, öne çıkan makale, 3 kart; + mekân bandı (Düşünce-Merkezi.png), haberler, bülten |
| Hakkımızda | `hakkimizda.html` | Biz Kimiz? (koordinatör metni, `WEB -2.docx`) · Başkan’ın Mesajı özeti · Amaçlar ve Hedefler · Çalışma Alanları · Kurtulmuş özeti · Mekân · Logonun Hikâyesi (+ İstanbulensis fotoğrafı) |
| Dr. İsmail Niyazi Kurtulmuş Kimdir? | `ismail-niyazi-kurtulmus.html` | Koordinatör metni + kitaptan zaman çizelgesi, hatıra, muayenehane. 2026-11-27: İYC vurgusu sadeleştirildi; fotoğraflar yalnızca doğrudan Kurtulmuş (portre, Dolmabahçe, iki diploma) |
| Başkan’ın Mesajı | `baskan.html` | Mesaj: koordinatör metni "Fikir üreten bir şehir için" (`WEB -2.docx`); özgeçmiş sultanbeyli.bel.tr/baskan bilgilerinden kendi cümlelerimizle |
| İhtisas Halkaları | `ihtisas-halkalari.html` | Koordinatör dokümanı (`SDM- WEB SİTESİ.docx`) metni; amblem üzerinde 6 halka şeması; katılım. **Yeni metin bekleniyor** |
| Programlar | `programlar.html` | İhtisas Halkaları özeti · Düşünce Gündemi (koordinatör metni + 2 görsel) · Sempozyumlar / Paneller / Çalıştaylar (taslak tanım, "yakında") |
| Haberler | `haberler.html` + `haber-*.html` | Tarih sırası (yeni üstte): İnşa yayın ve danışma kurulu (Kasım 2026, **metin bekleniyor**) · Açılış (24 Ekim 2026, bel.tr haberinden özet) · İnşa 3 |
| İletişim | `iletisim.html` | Adres, 444 98 92, sdm@sultanbeyli.bel.tr, İnşa e-postası, harita |
| İnşa Dergisi | `insa.html` | 3 sayının kapakları + içindekiler (başlık, İng. başlık, yazar, kurum, sayfa, DOI); dergi hakkında, kurullar, gönderim |
| Galeri, Yayınlar (kitaplar), EN, KVKK, Çerez | — | Yapılmadı (menüde bağlantılı) |

Menü (2026-11-27, koordinatörle): Hakkımızda (Biz Kimiz? · Başkan’ın Mesajı · Amaçlar ve Hedefler · Dr. İsmail Niyazi Kurtulmuş · Mekân)
· Programlar (İhtisas Halkaları · Düşünce Gündemi · Sempozyumlar · Paneller · Çalıştaylar) · Yayınlar (İnşa Dergisi) · Haberler · Galeri · İletişim.
"Etkinlikler" kaldırıldı. Yeni haber eklerken: `haber-<ad>.html` + haberler.html listesinin en üstü + ana sayfa haber kutusu.

## Kaynaklar

- Mekân fotoğrafları: `2026-11-11 Fotoğraflar` (Kasım 2026 çekimi; DSC/DJI). `Dusunce-Merkezi.png`
  özellikle istendi → ana sayfa mekân bandı ve Hakkımızda vitrini.
- Kurtulmuş: *Hatıradan Hafızaya* (İYC, 3 cilt) — `2025-01-31 İlim Yayma Hafıza Kitabı`
  `MNA_İYC_Hatıradan Hafızaya_17-09-2026 Üç Cilt Tasnif.idml` metninden; ağırlıkla Numan Kurtulmuş
  söyleşisi. Diplomalar: lise (İstanbul Erkek Lisesi, 1938; Ünye, R.1336=1920), İmam Hatip ikinci devre (1 Temmuz 1971).
- Kitap dipnotu: **Kurtulmuş 68 kurucu arasında değil, yönetim kurulu üyesi** — sitede "kurucu" denmiyor.
- İhtisas Halkaları: `SDM- WEB SİTESİ.docx` (koordinatör, 2026-11-15); görseller `Web varlıkları/Koordinatör/` altına çıkarıldı.
  Salon görseli bir görselleştirme (temsilî) — altındaki gömülü yazı kırpıldı. Şema görseli yerine amblem SVG'si + HTML/SVG etiketler.
- Başkan fotoğrafları: `ali-tombas-detay.jpeg`, `calismalar-hizlandi-haber-6-scaled.jpeg` (WEB Sitesi kökü; sultanbeyli.bel.tr).
- İnşa 1–2: içindekiler ve künye InDesign kaynaklarından (`İnşa 1 REV3 165x235.indd`, `İnşa 2 YENİ.indd`); kapaklar WEB kapak
  PDF'lerinden InDesign ile JPG (`assets/img/insa/sayi-N.jpg`). 1. ve 2. sayıyı "İnsan ve Şehir Akademisi" yayımlamış; editör Ömer Türker.
- Eserler (ana sayfa): David Collection (minyatür 94/2006 fol.130v, plaket), British Museum (matara), Met (kilim).

## Sunucu ve yayın (Bilgi İşlem, 2026-11-24)

Kaynak: `../2026-11-24 Bilgi İşlem Bilgileri/dusuncemerkezi_bilgileri.pdf`. **Şifreler yalnızca o belgede; bu dosyaya, Git'e ve betiklere yazılmaz.**

- Adres: `dusuncemerkezi.sultanbeyli.bel.tr` (SSL var). Demo: `/demo` (şifreli korunmuş dizin).
- Linux, PHP 8.3, MySQL (`dusuncemervt`; phpMyAdmin `www.sultanbeyli.bel.tr:8443` — büyük olasılıkla Plesk). Disk sorunu yok.
- Yükleme: FTP, port 21 (şifresiz bağlantı — FTPS/SFTP soruldu).
- E-posta: `dusuncemerkezi@sultanbeyli.bel.tr`, sunucu `mail.sultanbeyli.bel.tr`; gönderim sınırı yok, ek 25 MB;
  SPF/DKIM/DMARC var. İletişim ve başvuru formları bu adrese.
- Listmonk kurulabilir, kurulmadı. KVKK: belediyenin genel aydınlatma metni. Kurumsal kimlik: sultanbeyli.bel.tr/kurumsal-kimlik.
- Yedekleme var; sorunlarda Bilgi İşlem Müdürlüğü.
- İçerik onayı ve belediye koordinasyonu: SDM koordinatörü.

## Teyit / onay bekleyenler

- [x] Kurtulmuş'un vefatı: 12 Ağustos 1986, Edirnekapı Şehitliği (koordinatör metni). Vefat yeri metinde yok.
- [ ] Kurtulmuş hatıralarındaki "revir doktoru" anlatıcısının adı; Necip Taylan atfının teyidi
- [x] Tıp: İstanbul Üniversitesi Tıp Fakültesi, 1945 (koordinatör metni)
- [ ] Amaçlar/Hedefler, Çalışma Alanları metinleri — kurum onayı (taslak notu sayfada)
- [ ] Başkan'ın Mesajı — Başkanlık onayı + Ali Tombaş fotoğrafı
- [ ] Görsel hakları: David Collection görselleri izin gerektirir; British Museum CC BY-NC-SA; Met Open Access
- [ ] Harita konumu (şimdilik "Aydos Kalesi, Sultanbeyli" araması) ve adres
- [ ] Telefon, kurumsal e-posta; sosyal medya hesap adları (`sultanbeylidm`)
- [ ] **İhtisas Halkaları: "Din ve İrfan" mı "İnanç ve İrfan" mı?** (şema ve giriş metni "Din", docx alt başlığı "İnanç"; sitede "Din ve İrfan")
- [x] Başkan’ın mesajı (koordinatör, 2026-11-27) ve özgeçmiş (bel.tr)
- [ ] **E-posta adresi:** koordinatör `sdm@sultanbeyli.bel.tr` verdi; Bilgi İşlem `dusuncemerkezi@sultanbeyli.bel.tr` tanımladı — hangisi?
- [ ] İnşa yayın ve danışma kurulu haberinin metni, tarihi; açılış haberi için tören fotoğrafları (bel.tr haberinde 8 görsel)
- [x] İstanbulensis: 2 açık lisanslı fotoğraf eklendi (Wikimedia Commons, Motohiro Sunouchi, CC BY 4.0 — atıf sayfada; kaynak `Web varlıkları/Istanbulensis-Commons`). Not: koleksiyon bitkisi, Commons açıklamasında köken "Aydın" yazıyor.
- [ ] İstanbulensis: S. Yüzbaşıoğlu fotoğrafı için kullanım izni. Doğal ortam fotoğrafı için iNaturalist'te izin istenebilir: ahmettahaturk (Şalgamlı Ormanı, Sultanbeyli, CC BY-NC, gözlem 70218163), Levent Can (Aydos Ormanı, tüm hakları saklı, gözlem 55621888).
- [ ] Logo metni "Aydos Ormanı ... açtığı tek yerdir" diyor; iNaturalist kayıtları Kartal, Beykoz, Çekmeköy'de de gösteriyor — koordinatörle ifadeyi teyit et.
- [ ] Yayınlar menüsü şimdilik yalnızca İnşa; kitaplar/raporlar sayfası gelince eklenecek
- [ ] Sempozyum, panel, çalıştay tanımları (taslak)
- [ ] İnşa 2 — Mustafa Öksüz makalesinin DOI'si künyede 1. sayıdaki Midilli makalesiyle aynı (10466527); doğru DOI bulunana kadar bağlantı yok
- [ ] İnşa 1 sayfa numaraları: içindekiler ile makale künyeleri bazı yazılarda farklı (ör. Yıldız 94–113 / 98–115); sitede içindekiler esas alındı
- [ ] İnşa 2'nin makale PDF'leri yalnızca eski `Makaleler PDF` klasöründe (tam sayıdan önce); güncel makale PDF'leri gelirse eklenecek
- [ ] Bülten formu servisi; İnşa amaç ve kapsam metni; yayın listesindeki editör adları

## İhtisas Halkaları: dönem programı ve kayıt (2026-12-04)

Koordinatörün isteği: İnsan ve Şehir Akademisi'ndeki "İnşa Okumaları" yapısı (liste → etkinlik sayfası → Kayıt Ol → ulakBELL formu).

- Veri: `_kaynak/veri/halkalar.json` (dönem, her halkanın başlığı, yürütücüsü, başlangıç tarihi, hafta sayısı, saati, kontenjanı, bağlam metni, `ulak` adresi, `afis` görseli). `olustur.py` buradan üretir:
  `ihtisas-halkalari.html` içindeki "Dönem programı" kartları (`{{HALKA_KARTLARI}}`), alan kartlarındaki bağlantılar (`{{HALKA_BAG:slug}}`) ve `halka-<slug>.html` sayfaları.
- Afiş yoksa SDM kimliğinde tipografik kart çizilir; afiş gelirse `assets/img/halka/<dosya>` + `"afis": "<dosya>"`.
- **Kayıt Ol:** her halka için Bilgi İşlem'in ulakBELL'de açacağı WebBasvuru formuna gider (`https://ulakbel.sultanbeyli.bel.tr/WebBasvuru/<form-adı>#/`, yeni sekme). `ulak` boşken düğme "Kayıt yakında açılacak" (pasif).
  T.C. kimlik no ve SMS doğrulaması belediye sisteminde kalır; sitemizde kişisel veri toplanmaz.
- ulakBELL formu için önerilen alanlar (İnsan ve Şehir formuyla aynı): T.C. Kimlik No · Doğum tarihi · Ad · Soyad · Cep telefonu · E-posta · Eğitim durumu · Okul · Bölüm · Çalışma durumu · İlçe · İlana nereden ulaştınız · KVKK onayı · SMS doğrulama.
  Halkalara özgü eklenebilir: Kurum / unvan · Halkaya katılma amacı (kısa metin) · Daha önce okuduğu ilgili eserler.
- [ ] **Koordinatörden:** halka başlıkları, yürütücüler, tarih ve saatler, kontenjan, varsa afişler. Gelince `taslak: false`.
- [ ] **Bilgi İşlem'den:** 6 halka için ulakBELL formları ve adresleri; formun başlığında halka adı, tarih ve yer.
### Kesinleşmiş programlar (2026-12-24)
- `halkalar.json` → `programlar`: oturum oturum tarihli gerçek programlar; altı taslak halkadan ayrıdır. "Güncel program" bölümü ve `halka-<slug>.html` üretilir.
- İlk program: **Bir Temeddün Hareketi**, İhsan Fazlıoğlu (hocanın isteğiyle unvansız; İstanbul Medeniyet Üniversitesi), 9–30 Ocak 2027 cumartesi 14.00–15.30. İlk üç oturum lisansüstü öğrenciler ve araştırmacılara, 30 Ocak herkese açık.
- Afişler (2026-12-25 seçimi): Afiş 1 – Lisansüstü, Afiş 2 – Herkese Açık Konferans (`afisler` listesi; İhtisas Halkaları sayfasında ilki görünür). Kaynağı `Postlar/2027-01 Bir Temeddün Hareketi/kaynak/` ve açık INDD `…/INDD Kaynak/` (depo dışında).
- Bekleyen: ulakBELL başvuru adresi (`ulak`); tarih–konu eşleşmesi ve yer için koordinatör teyidi.

## Revizyon günlüğü

- 2026-11-05 — İlk HTML sürümü: ana sayfa (A, B), İnşa sayfası.
- 2026-11-06 — Kullanıcı `SDM Ana Sayfa.indd` ile yeni ana sayfa düzenini tasarladı.
- 2026-11-15 — Proje kaydı ve Git deposu.
- 2026-11-15 — Ana sayfa INDD düzeninde yeniden kuruldu; şablon sistemi (`_kaynak/` + `olustur.py`);
  Hakkımızda açılır menüsü ve sayfası; Dr. İsmail Niyazi Kurtulmuş Kimdir? sayfası; mekân fotoğrafları;
  InDesign çalışma dökümanı ve araçları. Eski ana sayfa A/B: commit 5619b97.
- 2026-11-16 — Başkan’ın Mesajı sayfası (lorem ipsum + fotoğraf); İhtisas Halkaları sayfası (koordinatör metni, amblem şeması);
  İnşa sayfası üç sayıyı kapsayacak şekilde genişletildi (kapaklar, içindekiler); menü ve alt bilgi bağlantıları; çalışma dökümanı 6 sayfa.
- 2026-11-16 — İnşa PDF'leri: 3 tam sayı + 17 makale (1. ve 3. sayı) `assets/pdf/insa/`; `_araclar/pdfler.ps1`, `.gitignore`.
- 2026-11-16 — Kurtulmuş sayfası koordinatör metniyle yeniden kuruldu (vefat 1986, tıp 1945, İYC yönetimi 1959–1976, vakıf kuruculukları, merkezin 24 Ekim 2026 açılışı); "Şehir Düşünce Merkezimizi" → "Düşünce Merkezimizi" düzeltildi.
- 2026-11-16 — Ana sayfa haberleri: 24 Ekim 2026 açılış haberi (Kurtulmuş sayfasının miras bölümüne bağlı); İnşa haberi insa.html'e bağlandı.
- 2026-11-27 — Koordinatör revizyonları: yeni menü (Hakkımızda · Programlar · Yayınlar · Haberler · Galeri · İletişim; Etkinlikler kaldırıldı);
  Programlar, Haberler, iki haber (açılış, İnşa yayın ve danışma kurulu) ve İletişim sayfaları; Başkan mesajı ve özgeçmişi; Hakkımızda "Biz Kimiz?" yeni metin
  ve yeni bölüm sırası; Kurtulmuş sayfasında İYC vurgusu sadeleştirildi, toplu fotoğraflar çıkarıldı; yeni iletişim bilgileri; İstanbulensis fotoğrafı.
- 2026-11-29 — Logonun hikâyesine 2 İstanbulensis fotoğrafı (Commons, CC BY 4.0) ve atıf satırı eklendi; çiçek notundaki "yalnızca Aydos" ifadesi yumuşatıldı.
