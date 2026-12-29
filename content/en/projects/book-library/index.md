---
title: "Book library"
kicker: "A Nextcloud app"
tagline: "Your ebooks, paper books and audiobooks, organized right inside Nextcloud. Your books stay ordinary files, so they are still there if you ever stop using the app."
weight: 10
icon: "/img/projects/book-library/icon.svg"
facts: ["Free Software (AGPL)", "contributors welcome", "multilingual"]
links:
  - title: "Get it in the App Store"
    url: "https://apps.nextcloud.com/apps/book_library"
    icon: "download"
    primary: true
  - title: "Source code on GitHub"
    url: "https://github.com/schiessle/book_library"
    icon: "github"
screenshot:
  image: "/img/projects/book-library/library.webp"
  caption: "The library with the books you are reading, your “Up next” list and the books you added recently"
features:
  - icon: "book"
    title: "Shelves and tags"
    text: "Sort your books onto shelves, tag them with the regular Nextcloud tags and browse them by author, sorted by last name."
  - icon: "headphones"
    title: "Every format"
    text: "Ebooks, the paper books you own or borrowed and audiobooks: “Listen on Spotify” opens the book in the service or its app on your phone."
  - icon: "check-circle"
    title: "Reading status and ratings"
    text: "Keep track of what you are reading and what you have read, line up the books you want to read next and rate them with one to five stars."
  - icon: "pencil"
    title: "Notes and highlights"
    text: "Write notes about a book and keep the passages you highlighted. Highlights from a PocketBook e-reader can be synced. Other sync sources can be added."
  - icon: "paper-plane"
    title: "Send to your e-reader"
    text: "Email the EPUB of a book to your Kindle, PocketBook or any other e-reader with an email address."
  - icon: "search"
    title: "Part of Nextcloud"
    text: "Find your books in the Nextcloud search, see what's up next on the dashboard and jump from a file in the Files app to its book."
gallery:
  - image: "/img/projects/book-library/paper-book.webp"
    caption: "A book you own as paper book and audiobook"
  - image: "/img/projects/book-library/highlights.webp"
    caption: "The passages you highlighted while reading"
  - image: "/img/projects/book-library/read-best-rated.webp"
    caption: "The books you have read, best rated first"
  - image: "/img/projects/book-library/dashboard.webp"
    caption: "“Up next” and “Recently finished” on the Nextcloud dashboard"
cta:
  title: "Try it"
  text: "Install Book library from the app management of your Nextcloud, or download it from the Nextcloud App Store. Bugs, ideas and pull requests are welcome on [GitHub](https://github.com/schiessle/book_library/issues)."
storage:
  title: "Your books stay yours"
  text: |
    There is no hidden database you depend on. Every book is a folder, every shelf is a folder, and your notes and highlights are plain Markdown files next to the book. They sync to your devices, you can share them like any other file, and the metadata uses the same `metadata.opf` format as Calibre.

    ```
    books/
    ├── Classics/                   ← a shelf
    │   ├── Pride and Prejudice/    ← a book
    │   │   ├── pride-and-prejudice.epub
    │   │   ├── README.md           ← your notes
    │   │   └── highlights.md       ← your highlights
    │   └── Der Process/            ← a paper book
    │       ├── metadata.opf
    │       └── cover.jpg
    └── …
    ```
---

I read a lot, whether it's ebooks on my e-reader, paper books from my shelf or the library, or the occasional audiobook. What I always missed was one place for all of them, with my notes, my highlights and what I want to read next. And since my files already live in my own Nextcloud, that's where this place belongs.

Book library turns a folder in your Nextcloud into a book shelf. It shows your books with their covers, lets you sort them onto shelves, keep notes and track what you are reading.
