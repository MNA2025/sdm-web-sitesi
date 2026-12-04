# Sultanbeyli Düşünce Merkezi — Web Sitesi

Dr. İsmail Niyazi Kurtulmuş Sultanbeyli Düşünce Merkezi (SDM) kurumsal web sitesi.
Statik HTML/CSS/JS; veritabanı ve sunucu tarafı kod henüz yok (giriş paneli sonraki aşama).

Ayrıntılı proje notları, sayfa durumu ve teyit bekleyen konular: [PROJE.md](PROJE.md).

## Demo kurulumu

Hedef: `https://dusuncemerkezi.sultanbeyli.bel.tr/demo/` (şifreli korunan dizin, arama motorlarına kapalı).

**Sunucuya yüklenecekler** (depo kökünden, klasör yapısı korunarak):

```
*.html          üretilmiş sayfalar (index.html ana sayfa)
assets/         css, js, fonts, img, pdf (İnşa dergisi PDF'leri, ~100 MB)
bulten/         eBülten 01 e-posta şablonu ve görselleri (isteğe bağlı)
```

**Yüklenmeyecekler:** `_kaynak/`, `_araclar/`, `_tasarim/`, `PROJE.md`, `README.md`, `.git*`.

Bütün bağlantılar göreli olduğu için site `/demo/` alt dizininde de kökte de çalışır.

Demo için öneriler:
- `/demo/` dizininde parola koruması (Plesk "Parola korumalı dizin" ya da `.htaccess` + `.htpasswd`)
- `X-Robots-Tag: noindex, nofollow` başlığı ya da `/demo/` için `robots.txt` yasağı
- FTP yerine FTPS/SFTP tercih edilmeli (Bilgi İşlem'e soruldu)

Sunucu erişim bilgileri bu depoda **yoktur**; Bilgi İşlem'den ayrıca alınır.

## Yerelde çalıştırma

```
python -m http.server 8765 -d .
```
→ http://127.0.0.1:8765

## Düzenleme akışı

Kökteki `*.html` dosyaları **üretilir**, elle düzenlenmez.

1. Sayfa gövdeleri `_kaynak/sayfalar/*.html` (ilk satırda künye yorumu: başlık, açıklama, menü),
   ortak baş/menü ve alt bilgi `_kaynak/parcalar/ust.html`, `alt.html`
2. Stil: `assets/css/style.css`
3. Derleme: `python _araclar/olustur.py` (yalnızca Python standart kitaplığı)
4. İhtisas Halkaları dönem programı: `_kaynak/veri/halkalar.json` → kartlar ve `halka-*.html` sayfaları.
   Kayıt Ol düğmesi her halkanın ulakBELL WebBasvuru adresine gider (`ulak` alanı; ayrıntı PROJE.md).

`_tasarim/`: yalnızca inceleme için, sunucuya yüklenmez.
- `ulak-maket.html`: ulakBELL başvuru formu için alan önerisi (maket, veri göndermez; gerçek form Bilgi İşlem'ce ulakBELL'de açılır).
  Yerel sunucuda http://127.0.0.1:8765/_tasarim/ulak-maket.html
- `onizleme/`: İhtisas Halkaları ekran görüntüleri; 4–5 numaralar `ulak` adresi girilince görünecek etkin "Kayıt Ol" hâlidir.

`_araclar/` altındaki görsel/PDF/ekran araçları (PowerShell, InDesign JSX) özgün dosyaların bulunduğu
tasarım bilgisayarına göre yazılmıştır; çıktıları depoya işlenmiş olduğundan demo için gerekmez.

## eBülten

`bulten/ebulten-01.html`: 600 px tablo tabanlı e-posta (satır içi stil, PNG logo, MSO uyumu).
Gönderim Listmonk ile düşünülüyor (`{{ MessageURL }}`, `{{ UnsubscribeURL }}` etiketleri).
**Göndermeden önce** `img/…` ve `../…` göreli bağlantıları mutlak adrese çevrilmeli.

## Bilinen eksikler

- Galeri, Yayınlar (kitaplar), İngilizce sürüm, KVKK ve Çerez sayfaları yok (menüde bağlantılı)
- Bülten abonelik ve iletişim formları çalışmıyor (servis seçilmedi)
- Giriş paneli (içerik girişi, onay akışı) ve Listmonk kurulumu: Ocak 2027
- Metin ve görsel onayları: PROJE.md → "Teyit / onay bekleyenler"

Hata ve eksikleri GitHub **Issues** üzerinden kaydedelim; her kayıtta sayfa adı ve ekran görüntüsü olsun.
