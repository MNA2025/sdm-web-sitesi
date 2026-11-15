// Sultanbeyli Düşünce Merkezi — arayüz davranışları
(function () {
  var govde = document.body;

  // Mobil menü
  var dugme = document.querySelector('.menu-dugme');
  function menuKapat() { if (govde.classList.contains('menu-acik')) dugme.click(); }
  if (dugme) {
    dugme.addEventListener('click', function () {
      var acik = govde.classList.toggle('menu-acik');
      dugme.setAttribute('aria-expanded', acik ? 'true' : 'false');
      govde.style.overflow = acik ? 'hidden' : '';
    });
    document.querySelectorAll('.ana-nav a').forEach(function (a) { a.addEventListener('click', menuKapat); });
  }

  // Açılır alt menü: fareyle üzerine gelince CSS açar; dokunmatik ve klavye için düğme
  function altMenuleriKapat() {
    document.querySelectorAll('.acilir.acik').forEach(function (li) {
      li.classList.remove('acik');
      li.querySelector('.acilir-dugme').setAttribute('aria-expanded', 'false');
    });
  }
  document.querySelectorAll('.acilir').forEach(function (li) {
    var b = li.querySelector('.acilir-dugme');
    if (!b) return;
    b.addEventListener('click', function (e) {
      e.stopPropagation();
      var acik = !li.classList.contains('acik');
      altMenuleriKapat();
      li.classList.toggle('acik', acik);
      b.setAttribute('aria-expanded', acik ? 'true' : 'false');
    });
  });
  document.addEventListener('click', altMenuleriKapat);
  document.addEventListener('keydown', function (e) {
    if (e.key !== 'Escape') return;
    altMenuleriKapat();
    if (dugme) menuKapat();
  });

  if (!('IntersectionObserver' in window)) return;

  // Menü şeridi üste yapışınca küçük amblemi göster
  var ust = document.querySelector('.ust'), nav = document.querySelector('.ana-nav');
  if (ust && nav) {
    new IntersectionObserver(function (g) { nav.classList.toggle('yapisik', !g[0].isIntersecting); }).observe(ust);
  }

  // Sayfa içi sekmelerde ekrandaki bölümü işaretle
  var sekmeler = document.querySelectorAll('.hk-sekme a[href^="#"]');
  if (sekmeler.length) {
    var gozcu = new IntersectionObserver(function (girdiler) {
      girdiler.forEach(function (g) {
        if (!g.isIntersecting) return;
        sekmeler.forEach(function (a) {
          if (a.getAttribute('href') === '#' + g.target.id) a.setAttribute('aria-current', 'true');
          else a.removeAttribute('aria-current');
        });
      });
    }, { rootMargin: '-40% 0px -55% 0px' });
    sekmeler.forEach(function (a) {
      var hedef = document.getElementById(a.getAttribute('href').slice(1));
      if (hedef) gozcu.observe(hedef);
    });
  }
})();
