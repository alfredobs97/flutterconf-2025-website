<p align="center">
	<img src="./.github/assets/flutterconf-logo.png" alt="FlutterConf Spain logo" width="150">
</p>

<p align="center">
	<img src="https://github.com/alfredobs97/flutterconf-2025-website/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI Build Status">
	<img src="https://github.com/alfredobs97/flutterconf-2025-website/actions/workflows/codeql.yml/badge.svg?branch=main" alt="CodeQL Status">
	<img src="https://github.com/alfredobs97/flutterconf-2025-website/actions/workflows/firebase-hosting-merge.yml/badge.svg?branch=main" alt="Firebase Hosting Status">
</p>

<p align="center">Official website for FlutterConf Spain, the reference conference for the Flutter community in Spain.</p>

<p align="center">
	Looking for the live site? Visit <a href="https://flutterconf.es/">flutterconf.es</a>.
</p>

## Overview

FlutterConf Spain is the official website for the conference that brings together the Flutter community in Spain. The site presents the event, its agenda, speakers, sponsors, community information, and contact details in a multilingual setup.

## Stack

- Jaspr (Dart), pre-rendered with client hydration
- Tailwind CSS v4 (standalone CLI)
- Firebase Hosting and Analytics
- i18n in Spanish and English

## What it includes

- The current edition on `/`, and every past edition on its own page (`/2026`, `/2025`), reachable from the "Ediciones" menu and the footer.
- Agenda, sponsors, venues and FAQ for each edition.
- "Nuestra Historia" (`/about-us`), community and code of conduct pages.
- Spanish and English content.

## Editions

Each edition is data in `lib/editions/`. One page component (`EditionPage`) renders any of them. To open a new edition, for example 2028:

1. Create `lib/editions/data_2028.dart` with an `Edition(year: 2028, status: EditionStatus.upcoming, ...)`. Fill in what is known: hero image, dossiers, and later the register URL, venues, agenda and sponsors. Sections without data are simply not shown.
2. Add an `edition2028` block to **both** `lib/l10n/translations_es.dart` and `translations_en.dart`. Copy the `edition2027` block as a starting point: it needs `hero`, `sponsors` and `info.faq`.
3. In `lib/editions/registry.dart`, add `edition2028` to `editions` and point `currentEdition` to it.
4. Mark the previous edition as `EditionStatus.past`. Set its `talksUrl`, `albums` and `coverImage`, and add a `recap` block plus a past-tense FAQ to its translations.

The previous edition then gets its own route (`/2027`) automatically. It also appears in the "Ediciones" menu, in the footer and in the home block about the latest edition. Add it to "Nuestra Historia" (`lib/pages/about_us_page.dart`) by hand.

## Local development

Requirements: the [Dart SDK](https://dart.dev/get-dart) 3.13.x (Dart 3.14+ is not supported yet by jaspr 0.23) and the [Tailwind CSS v4 standalone CLI](https://github.com/tailwindlabs/tailwindcss/releases) (v4.2.4) available on your `PATH` as `tailwindcss`.

```bash
dart pub get
dart pub global activate jaspr_cli 0.23.5

# In one terminal: rebuild the CSS on changes
tool/build_css.sh --watch

# In another terminal: start the dev server
jaspr serve
```

The application runs at `http://localhost:8080`.

## Build

```bash
tool/build_css.sh && jaspr build
```

The static output is generated in `build/jaspr` (the directory served by Firebase Hosting).

## License

This project is distributed under the custom FlutterConf Spain license. See [LICENSE](LICENSE) for the full text.
