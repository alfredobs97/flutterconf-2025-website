/// A FlutterConf edition described as data.
///
/// Sections receive an [Edition] and read its texts from the `edition<year>` block of the
/// translation files through [Edition.k], e.g. `context.t(edition.k('hero.date'))`.
/// The editions themselves are listed in `registry.dart`.
library;

import '../data/models.dart';

enum EditionStatus { upcoming, past }

typedef Sponsor = ({String name, String logoUrl, String website});

/// Logo size used for every sponsor of a tier.
enum SponsorTierSize { platinum, gold, collaborator }

/// [titleKey] is a translation key, e.g. `sponsors.goldSponsors`.
typedef SponsorTier = ({String titleKey, SponsorTierSize size, List<Sponsor> sponsors});

/// [name] is a proper noun (not translated); [labelKey] and [locationKey] are translation keys.
typedef Venue = ({String labelKey, String name, String locationKey, String logoUrl, String logoAlt, String mapsUrl});

/// External link with a translated label. For sponsor dossiers, [gtagEvent] is logged on click when set.
typedef EditionLink = ({String labelKey, String url, String? gtagEvent});

class Edition {
  const Edition({
    required this.year,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.heroImage,
    this.coverImage,
    this.mapsUrl,
    this.registerUrl,
    this.talksUrl,
    this.albums = const [],
    this.sponsorDossiers = const [],
    this.venues = const [],
    this.agenda = const [],
    this.sponsorTiers = const [],
    this.hasCustomPage = false,
  });

  final int year;
  final EditionStatus status;

  /// First and last day (`yyyy-MM-dd`), used by the structured data in `lib/seo.dart`.
  final String startDate;
  final String endDate;

  /// Background photo of the hero section.
  final String heroImage;

  /// Photo used when the edition is shown as a past edition (home and "Nuestra Historia").
  final String? coverImage;

  /// Google Maps link of the main venue, used by the hero location.
  final String? mapsUrl;

  /// Registration form; the register buttons are only shown when it is set.
  final String? registerUrl;

  /// YouTube playlist with the recorded talks.
  final String? talksUrl;
  final List<EditionLink> albums;
  final List<EditionLink> sponsorDossiers;
  final List<Venue> venues;
  final List<Session> agenda;
  final List<SponsorTier> sponsorTiers;

  /// The edition has its own hand-written page (only 2025) instead of `EditionPage`.
  final bool hasCustomPage;

  /// Page title, e.g. `FlutterConf 2027`.
  String get title => 'FlutterConf $year';

  /// Archive route of the edition, e.g. `/2026`.
  String get path => '/$year';

  bool get isPast => status == EditionStatus.past;

  /// Translation key inside this edition's block, e.g. `k('hero.date')` -> `edition2026.hero.date`.
  String k(String key) => 'edition$year.$key';
}
