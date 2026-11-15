// Çalışma dökümanından paylaşılabilir önizleme PDF'i üretir.
// Çıktı: "2026-11-05 WEB Sitesi/SDM Web Sitesi Önizleme <tarih>.pdf"
// Önce calisma_dokumani.ps1 çalıştırılmalı (güncel ekran görüntüleri için).
#target indesign
(function () {
  var kok = File($.fileName).parent.parent.parent;
  var kaynak = File(kok + "/Çalışma Dökümanı/SDM Web Çalışma Dökümanı.indd");
  var t = new Date();
  var tarih = t.getFullYear() + "-" + ("0" + (t.getMonth() + 1)).slice(-2) + "-" + ("0" + t.getDate()).slice(-2);
  var hedef = File(kok + "/SDM Web Sitesi Önizleme " + tarih + ".pdf");
  app.scriptPreferences.userInteractionLevel = UserInteractionLevels.NEVER_INTERACT;
  var doc = app.open(kaynak, false);
  // Revizyon notları katmanı PDF'e girmesin
  var notlar = doc.layers.itemByName("Revizyon notları");
  var gorunur = notlar.visible; notlar.visible = false;
  with (app.pdfExportPreferences) {
    pageRange = PageRange.ALL_PAGES;
    viewPDF = false;
    exportReaderSpreads = false;
    includeBookmarks = false;
  }
  doc.exportFile(ExportFormat.PDF_TYPE, hedef, false, app.pdfExportPresets.itemByName("[High Quality Print]"));
  notlar.visible = gorunur;
  doc.close(SaveOptions.NO);
  return decodeURI(hedef.fsName);
})();
