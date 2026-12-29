---
title: "Bücherei"
kicker: "Eine Nextcloud-App"
tagline: "Deine E-Books, gedruckten Bücher und Hörbücher, organisiert direkt in Nextcloud. Deine Bücher bleiben normale Dateien, sie sind also auch dann noch da, wenn du die App irgendwann nicht mehr nutzt."
weight: 10
icon: "/img/projects/book-library/icon.svg"
facts: ["Freie Software (AGPL)", "Mehrsprachig", "Mitmachen erwünscht"]
links:
  - title: "Im App Store holen"
    url: "https://apps.nextcloud.com/apps/book_library"
    icon: "download"
    primary: true
  - title: "Quellcode auf GitHub"
    url: "https://github.com/schiessle/book_library"
    icon: "github"
screenshot:
  image: "/img/projects/book-library/library.webp"
  caption: "Die Bücherei mit den Büchern, die du gerade liest, deiner Liste „Als Nächstes“ und den zuletzt hinzugefügten Büchern"
features:
  - icon: "book"
    title: "Regale und Schlagworte"
    text: "Ordne deine Bücher in Regale, vergib die normalen Nextcloud-Schlagworte und stöbere nach Autoren, sortiert nach Nachnamen."
  - icon: "headphones"
    title: "Jedes Format"
    text: "E-Books, gedruckte Bücher, die du besitzt oder ausgeliehen hast, und Hörbücher: „Auf Spotify anhören“ öffnet das Buch im Dienst oder in dessen App auf deinem Handy."
  - icon: "check-circle"
    title: "Lesestatus und Bewertungen"
    text: "Behalte im Blick, was du gerade liest und was du gelesen hast, plane die Bücher, die du als Nächstes lesen möchtest, und bewerte sie mit einem bis fünf Sternen."
  - icon: "pencil"
    title: "Notizen und Markierungen"
    text: "Schreib Notizen zu einem Buch und bewahre die Stellen auf, die du markiert hast. Markierungen von einem PocketBook-E-Reader lassen sich synchronisieren. Weitere Quellen für den Sync können hinzugefügt werden."
  - icon: "paper-plane"
    title: "An deinen E-Reader senden"
    text: "Schicke das EPUB eines Buchs per E-Mail an deinen Kindle, dein PocketBook oder jeden anderen E-Reader mit E-Mail-Adresse."
  - icon: "search"
    title: "Teil von Nextcloud"
    text: "Finde deine Bücher in der Nextcloud-Suche, sieh auf dem Dashboard, was als Nächstes kommt, und spring von einer Datei in der Dateien-App zum Buch."
gallery:
  - image: "/img/projects/book-library/paper-book.webp"
    caption: "Ein Buch, das du gedruckt und als Hörbuch hast"
  - image: "/img/projects/book-library/highlights.webp"
    caption: "Die Stellen, die du beim Lesen markiert hast"
  - image: "/img/projects/book-library/read-best-rated.webp"
    caption: "Die gelesenen Bücher, die besten zuerst"
  - image: "/img/projects/book-library/dashboard.webp"
    caption: "„Als Nächstes“ und „Zuletzt beendet“ auf dem Nextcloud-Dashboard"
cta:
  title: "Probier es aus"
  text: "Installiere die Book-App über die App-Verwaltung deiner Nextcloud oder lade sie aus dem Nextcloud App Store herunter. Fehler, Ideen oder Erweiterungen sind auf [GitHub](https://github.com/schiessle/book_library/issues) willkommen."
storage:
  title: "Deine Bücher bleiben deine"
  text: |
    Es gibt keine versteckte Datenbank, von der du abhängst. Jedes Buch ist ein Ordner, jedes Regal ist ein Ordner, und deine Notizen und Markierungen sind einfache Markdown-Dateien neben dem Buch. Sie werden auf deine Geräte synchronisiert, du kannst sie teilen wie jede andere Datei, und die Metadaten nutzen dasselbe Format `metadata.opf` wie Calibre.

    ```
    books/
    ├── Klassiker/                  ← ein Regal
    │   ├── Stolz und Vorurteil/    ← ein Buch
    │   │   ├── stolz-und-vorurteil.epub
    │   │   ├── README.md           ← deine Notizen
    │   │   └── highlights.md       ← deine Markierungen
    │   └── Der Process/            ← ein gedrucktes Buch
    │       ├── metadata.opf
    │       └── cover.jpg
    └── …
    ```
---

Ich lese viel, sei es auf meinem E-Reader, klassische Bücher, oder hin und wieder ein Hörbuch. Was mir immer gefehlt hat, war ein Ort für alle zusammen, mit meinen Notizen, meinen Markierungen und dem, was ich als Nächstes lesen will. Und weil meine Dateien sowieso in meiner eigenen Nextcloud liegen, gehört dieser Ort genau dorthin.

Die App macht aus einem Ordner in deiner Nextcloud ein Bücherregal. Sie zeigt deine Bücher mit ihren Covern, du kannst sie in Regale ordnen, Notizen schreiben und festhalten, was du gerade liest.
