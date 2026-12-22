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

1. Create `lib/editions/data_2028.dart` with an `Edition(year: 2028, status: EditionStatus.upcoming, ...)`. Fill in what is known: start and end dates, hero image, dossiers, and later the register URL, venues, agenda and sponsors.
   - Without a register URL the hero shows "Stay tuned".
   - Without an agenda, the agenda section is hidden.
   - Without venues, the info section shows only the code of conduct and the FAQ.
   - Without sponsor tiers, the sponsors section is a call for sponsors.
2. Add an `edition2028` block to **both** `lib/l10n/translations_es.dart` and `translations_en.dart`. Copy the `edition2027` block as a starting point: it needs `seo`, `hero`, `sponsors` and `info.faq`. Use `edition2026` as the model for the rest:
   - An agenda also needs `agenda.subtitle`, `agenda.tabs.*` and the sessions' `descriptionKey`s.
   - Venues need the keys of their `labelKey`/`locationKey`.
   - A missing key renders as the raw key.
3. In `lib/editions/registry.dart`, add `edition2028` to `editions` and point `currentEdition` to it.
4. Mark the previous edition as `EditionStatus.past`. Set its `talksUrl`, `albums` and `coverImage`, then update its translations as `edition2026` shows:
   - add a `recap` block;
   - rewrite its FAQ in the past tense;
   - give `hero.date` the final dates;
   - rewrite `seo` in the past tense (page title and description in search results);
   - turn `sponsors.title`/`subtitle` into a thank-you to its sponsors (past editions hide the dossier).

   Also review any text that points to "the next edition": the 2026 FAQ, for example, says that 2027 is on the home page.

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
tool/build_css.sh && jaspr build --sitemap-domain https://flutterconf.es
```

The static output is generated in `build/jaspr` (the directory served by Firebase Hosting).

## License

This project is distributed under the custom FlutterConf Spain license. See [LICENSE](LICENSE) for the full text.
