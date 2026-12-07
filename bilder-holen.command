#!/bin/bash
# Lädt alle Bilder der bisherigen Wix-Seite in den Ordner "bilder".
# Einmal ausführen, solange die Wix-Seite noch online ist.
# Mac: Rechtsklick auf diese Datei → «Öffnen» (beim ersten Mal nötig).

cd "$(dirname "$0")" || exit 1
mkdir -p bilder
W="https://static.wixstatic.com/media"

hole () {
  if curl -fsSL "$W/$2" -o "bilder/$1"; then
    echo "  ok   $1"
  else
    echo "  FEHLT $1"
  fi
}

echo "Lade Bilder …"
hole logo.png                  98e7d1_3a02d139fc334d18a0008ae91ad9790c~mv2.png
hole tito.png                  f0d789_6c515272c9264c10b148c2251d6d0eba~mv2.png
hole tito-grau.png             f0d789_87e29c91e2454b019e56765430fff149~mv2.png
hole karte.png                 f0d789_dc364527e0f94735ae30dbe98196b351~mv2.png
hole karte-grau.png            f0d789_b084d71955c8411880dda13486ee04c5~mv2.png
hole flagge.png                f0d789_bc3c815900db4b74b9534e5367d790c4~mv2.png
hole flagge-grau.png           f0d789_7c6ff55a8c5c4d22bd3e0eff199dd100~mv2.png
hole sebilj.png                f0d789_80c3e1175051472c8bd04351cc947a78~mv2.png
hole sebilj-grau.png           f0d789_b3a8d2d80c164b7da05a39d3894a17c3~mv2.png
hole figur.png                 f0d789_ee71344e6ed448a9a4a99fc2ff26eda8~mv2.png
hole figur-grau.png            f0d789_5b3affff379343c3bb36a000c6214d0d~mv2.png
hole spomenik.png              f0d789_5f82c7b107284ccb8435f3dc8efed4e3~mv2.png
hole spomenik-grau.png         f0d789_fa6f016dd5db435b88a043d6354a384a~mv2.png
hole hund.png                  f0d789_b6c6ccbbbfae45ca87928ced4f6778f2~mv2.png
hole hund-grau.png             f0d789_6ab631776ab8440fb4b5f693b31fe184~mv2.png
hole hochhaus.png              f0d789_18d943d36b6e44ec834aea255c32f7ce~mv2.png
hole hochhaus-grau.png         f0d789_587de7caf5354cf2b9280a37dcc28ccf~mv2.png
hole osteuropa-forum-basel.png 649fd2_82aabc2693c9406d966597352ede4e62~mv2.png
hole stiftung-dialog.png       649fd2_8b16485bc5cb4dceacce13f03ea4e554~mv2.png
hole workshop-material.png     649fd2_d89f0edf5a004ffb83216baeb212f9b8~mv2.png
hole team.jpg                  f0d789_c011f3882d1c4941a25a9935a0b80c2a~mv2.jpg
echo "Fertig. Die Bilder liegen im Ordner «bilder»."
