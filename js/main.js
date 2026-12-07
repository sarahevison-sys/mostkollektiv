// mostKollektiv – kleine Hilfsfunktionen

// 1) Bilder: Falls ein Bild im Ordner "bilder/" noch fehlt,
//    wird es vorübergehend vom bisherigen Wix-Server geladen.
document.querySelectorAll("img[data-wix]").forEach(function (img) {
  function ersatz() {
    img.removeEventListener("error", ersatz);
    img.src = "https://static.wixstatic.com/media/" + img.dataset.wix;
  }
  img.addEventListener("error", ersatz);
  if (img.complete && img.naturalWidth === 0) ersatz();
});

// 2) Buchungsformular: GitHub Pages kann keine Formulare verschicken.
//    Darum öffnet "Senden" eine fertig ausgefüllte E-Mail an das Kollektiv.
var formular = document.getElementById("buchung");
if (formular) {
  formular.addEventListener("submit", function (e) {
    e.preventDefault();
    var f = formular.elements;
    var zeilen = [
      "Name: " + f.name.value,
      "Vorname: " + f.vorname.value,
      "E-Mail: " + f.email.value,
      "Schule: " + f.schule.value,
      "Anzahl Schüler*innen: " + f.anzahl.value,
      "Wunschdatum 1: " + f.datum1.value + " " + f.zeit1.value,
      "Wunschdatum 2: " + f.datum2.value + " " + f.zeit2.value,
      "",
      "Nachricht:",
      f.nachricht.value
    ];
    var betreff = "Workshop-Anfrage ABC-Jugoslawiens – " + (f.schule.value || f.name.value);
    window.location.href =
      "mailto:mostkollektiv@gmail.com" +
      "?subject=" + encodeURIComponent(betreff) +
      "&body=" + encodeURIComponent(zeilen.join("\n"));
  });
}
