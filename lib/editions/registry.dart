/// All FlutterConf España editions with their own data, and which one is the current one.
///
/// To open a new edition: add `data_<year>.dart` plus its `edition<year>` translation block,
/// list it in [editions], point [currentEdition] to it and mark the previous one as past.
library;

import 'data_2025.dart';
import 'data_2026.dart';
import 'data_2027.dart';
import 'edition.dart';

/// Oldest first.
const List<Edition> editions = [edition2025, edition2026, edition2027];

/// Edition shown on `/`.
const Edition currentEdition = edition2027;

Edition editionByYear(int year) => editions.firstWhere((e) => e.year == year, orElse: () => currentEdition);

/// Past editions, newest first. Each one has its own route (`edition.path`).
List<Edition> get pastEditions => [
  for (final edition in editions.reversed)
    if (edition.isPast) edition,
];

/// Route where [edition] is rendered: `/` for the current edition, `/<year>` for the rest.
String pagePathOf(Edition edition) => edition.year == currentEdition.year ? '/' : edition.path;

/// Most recent past edition, featured on the home page while the current one is upcoming.
Edition get latestPastEdition => pastEditions.first;
