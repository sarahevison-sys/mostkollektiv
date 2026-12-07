# mostKollektiv – Website

Statische Website des mostKollektivs für **GitHub Pages**, übertragen von der bisherigen Wix-Seite (www.mostkollektiv.ch). Inhalte, Farben, Schrift (Poppins) und Aufbau sind übernommen.

## Aufbau

```
index.html        Start
vision.html       Vision
workshop.html     Workshop (mit Buchungsformular)
kollektiv.html    Kollektiv / Team
css/style.css     Gestaltung (Farben oben unter :root)
js/main.js        Bild-Ersatz und Formular
bilder/           Bilder (mit bilder-holen.command füllen)
```

## 1. Bilder holen (einmalig, solange Wix noch läuft)

Rechtsklick auf `bilder-holen.command` → **Öffnen**. Das Skript lädt alle 21 Bilder in den Ordner `bilder/`.
Alternativ im Terminal: `bash bilder-holen.command`

Solange ein Bild im Ordner fehlt, lädt die Seite es automatisch noch von Wix. Sobald Wix gekündigt ist, müssen die Bilder im Ordner liegen.

## 2. Auf GitHub veröffentlichen

1. Auf github.com ein neues Repository anlegen, z. B. `mostkollektiv` (öffentlich).
2. **Add file → Upload files**, den *Inhalt* dieses Ordners hineinziehen (inkl. `bilder/`), **Commit changes**.
3. **Settings → Pages**: Source «Deploy from a branch», Branch `main`, Ordner `/ (root)`, **Save**.
4. Nach 1–2 Minuten ist die Seite unter `https://BENUTZERNAME.github.io/mostkollektiv/` erreichbar.

## 3. Eigene Domain www.mostkollektiv.ch (optional)

1. In **Settings → Pages → Custom domain** `www.mostkollektiv.ch` eintragen (GitHub legt eine Datei `CNAME` an).
2. Beim Domain-Anbieter einen DNS-Eintrag setzen: `CNAME  www  →  BENUTZERNAME.github.io`
   Für die Adresse ohne «www» zusätzlich vier A-Einträge auf
   `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153`.
3. Wenn alles läuft: «Enforce HTTPS» anhaken.

Erst danach das Wix-Abo kündigen bzw. die Domain bei Wix lösen.

## Inhalte ändern

- **Neue Veranstaltung:** in `index.html` einen `<li class="termin">`-Block kopieren und oben einfügen. Für einen Link `<span class="termin-link">` durch `<a class="termin-link" href="https://…">` ersetzen.
- **Texte:** direkt in der jeweiligen `.html`-Datei bearbeiten (geht auch im Browser auf GitHub über den Stift).

## Buchungsformular

GitHub Pages kann keine Formulare verschicken. «Senden» öffnet darum das E-Mail-Programm mit einer fertig ausgefüllten Nachricht an mostkollektiv@gmail.com.
Wer echte Formular-Zustellung will, kann einen kostenlosen Dienst wie Formspree anbinden: dort ein Formular anlegen und in `workshop.html` beim `<form>` `action="https://formspree.io/f/…" method="POST"` ergänzen sowie in `js/main.js` den Abschnitt «Buchungsformular» löschen.
