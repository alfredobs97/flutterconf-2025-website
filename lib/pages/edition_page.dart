import 'package:jaspr/jaspr.dart';

import '../editions/registry.dart';
import '../layout/site_layout.dart';
import '../sections/about.dart';
import '../sections/agenda.dart';
import '../sections/contact.dart';
import '../sections/hero.dart';
import '../sections/info.dart';
import '../sections/past_event.dart';
import '../sections/sponsors_section.dart';

/// Page of one edition: the current one on `/`, past ones on `/<year>`.
///
/// Takes the [year] (not the `Edition`) because `@client` parameters must be serializable.
@client
class EditionPage extends StatelessComponent {
  const EditionPage({required this.year, super.key});

  final int year;

  @override
  Component build(BuildContext context) {
    final edition = editionByYear(year);
    final path = pagePathOf(edition);
    return SiteLayout(path: path, [
      Hero(edition),
      About(pagePath: path),
      SponsorsSection(edition),
      if (edition.agenda.isNotEmpty) Agenda(edition),
      if (!edition.isPast) PastEvent(latestPastEdition),
      Info(edition),
      Contact(pagePath: path),
    ]);
  }
}
