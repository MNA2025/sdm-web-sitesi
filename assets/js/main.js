// Mobil menü
(function () {
  var dugme = document.querySelector('.menu-dugme');
  if (!dugme) return;
  dugme.addEventListener('click', function () {
    var acik = document.body.classList.toggle('menu-acik');
    dugme.setAttribute('aria-expanded', acik ? 'true' : 'false');
    document.body.style.overflow = acik ? 'hidden' : '';
  });
  document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && document.body.classList.contains('menu-acik')) dugme.click();
  });
})();
