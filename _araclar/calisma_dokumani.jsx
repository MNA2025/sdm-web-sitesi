// SDM Web — InDesign çalışma dökümanı
// "Çalışma Dökümanı/ekran/*-1440.png" görüntülerini sayfa sayfa yerleştirir.
// Dosya yoksa oluşturur; varsa açar, bağlantıları günceller, sayfa boylarını eşitler,
// yeni sayfaları ekler. "Revizyon notları" katmanına dokunmaz.
// Çalıştırma: _araclar\calisma_dokumani.ps1
#target indesign
(function () {
  var kok = File($.fileName).parent.parent.parent; // .../2026-11-05 WEB Sitesi
  var klasor = Folder(kok + "/Çalışma Dökümanı");
  var ekran = Folder(klasor + "/ekran");
  var hedef = File(klasor + "/SDM Web Çalışma Dökümanı.indd");
  var sira = ["index", "hakkimizda", "ismail-niyazi-kurtulmus", "baskan", "ihtisas-halkalari", "insa"];
  var adlar = { "index": "Ana sayfa", "hakkimizda": "Hakkımızda", "ismail-niyazi-kurtulmus": "Dr. İsmail Niyazi Kurtulmuş Kimdir?", "baskan": "Başkan’ın Mesajı", "ihtisas-halkalari": "İhtisas Halkaları", "insa": "İnşa Dergisi" };

  // Sıralı liste + listede olmayan yeni sayfalar
  var dosyalar = ekran.getFiles("*-1440.png"), anahtarlar = [], i, j;
  for (i = 0; i < sira.length; i++) if (File(ekran + "/" + sira[i] + "-1440.png").exists) anahtarlar.push(sira[i]);
  for (i = 0; i < dosyalar.length; i++) {
    var a = decodeURI(dosyalar[i].name).replace("-1440.png", ""), var_ = false;
    for (j = 0; j < anahtarlar.length; j++) if (anahtarlar[j] == a) var_ = true;
    if (!var_) anahtarlar.push(a);
  }

  app.scriptPreferences.userInteractionLevel = UserInteractionLevels.NEVER_INTERACT;
  app.scriptPreferences.measurementUnit = MeasurementUnits.POINTS;
  var doc, yeni = !hedef.exists;
  if (yeni) {
    doc = app.documents.add(false);
    doc.documentPreferences.facingPages = false;
    doc.documentPreferences.pageWidth = 1440; doc.documentPreferences.pageHeight = 2000;
    doc.marginPreferences.properties = { top: 0, bottom: 0, left: 0, right: 0 };
    doc.layers[0].name = "Site (kilitli)";
    var notlar = doc.layers.add({ name: "Revizyon notları", layerColor: UIColors.RED });
    notlar.move(LocationOptions.AT_BEGINNING);
  } else {
    doc = app.open(hedef, false);
  }
  var siteK = doc.layers.itemByName("Site (kilitli)");
  siteK.locked = false;

  function sayfaBul(ad) {
    for (var k = 0; k < doc.pages.length; k++) if (doc.pages[k].label == ad) return doc.pages[k];
    return null;
  }
  for (i = 0; i < anahtarlar.length; i++) {
    var ad = anahtarlar[i], f = File(ekran + "/" + ad + "-1440.png");
    var s = sayfaBul(ad);
    if (!s) {
      s = (yeni && i == 0) ? doc.pages[0] : doc.pages.add(LocationOptions.AT_END);
      s.label = ad;
    }
    // Eski görseli kaldır, yenisini yerleştir
    var ogeler = s.allPageItems;
    for (j = ogeler.length - 1; j >= 0; j--) {
      try { if (ogeler[j].itemLayer == siteK && ogeler[j].parent.constructor.name == "Spread") ogeler[j].remove(); } catch (e) {}
    }
    var yer = s.place(f, [0, 0], siteK)[0];
    var cer = yer.parent; // görsel çerçevesi
    // PNG 96 dpi yerleşir; 1 px = 1 pt olacak şekilde sayfa genişliğine ölçekle
    var gb = yer.geometricBounds, olcek = 1440 / (gb[3] - gb[1]);
    yer.absoluteHorizontalScale = yer.absoluteHorizontalScale * olcek;
    yer.absoluteVerticalScale = yer.absoluteVerticalScale * olcek;
    cer.fit(FitOptions.FRAME_TO_CONTENT);
    var b = cer.geometricBounds; // [y1,x1,y2,x2]
    var yuk = b[2] - b[0];
    s.resize(CoordinateSpaces.INNER_COORDINATES, AnchorPoint.TOP_LEFT_ANCHOR, ResizeMethods.REPLACING_CURRENT_DIMENSIONS_WITH, [1440, yuk]);
    cer.move([s.bounds[1], s.bounds[0]]);
    // Sayfa adı etiketi (pano üzerinde, sayfanın solunda)
    var etiketAd = "etiket-" + ad, et = null;
    var sp = s.parent.textFrames;
    for (j = 0; j < sp.length; j++) if (sp[j].label == etiketAd) et = sp[j];
    if (!et) { et = s.parent.textFrames.add(siteK); et.label = etiketAd; }
    et.geometricBounds = [s.bounds[0], s.bounds[1] - 420, s.bounds[0] + 120, s.bounds[1] - 30];
    var tarih = new Date();
    et.contents = (adlar[ad] || ad) + "\r" + ad + ".html · " + tarih.getFullYear() + "-" + ("0" + (tarih.getMonth() + 1)).slice(-2) + "-" + ("0" + tarih.getDate()).slice(-2);
    et.texts[0].pointSize = 22;
  }
  // Sayfaları menü sırasına diz (notlar sayfalarıyla birlikte taşınır)
  for (i = 0; i < anahtarlar.length; i++) { var sy = sayfaBul(anahtarlar[i]); if (sy) sy.move(LocationOptions.AT_END); }
  siteK.locked = true;
  doc.layers.itemByName("Revizyon notları").locked = false;
  doc.save(hedef);
  doc.close(SaveOptions.NO);
  return "ok: " + anahtarlar.join(", ");
})();
