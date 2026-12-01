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

- Homepage sections for introduction, information, and contact.
- Event agenda and content.
- Sections for speakers, sponsors, community, and code of conduct.
- Structure ready for multilingual content.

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
