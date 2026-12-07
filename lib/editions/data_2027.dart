import 'edition.dart';

/// 2027 edition: May 2027 in Málaga. Exact date, venue, call for speakers and registration are still to be announced.
const edition2027 = Edition(
  year: 2027,
  status: EditionStatus.upcoming,
  heroImage: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1796167555/Flutter_Conf-234_1_1_evcz1w.jpg',
  sponsorDossiers: [
    (
      labelKey: 'sponsors.viewDossierEn',
      url: 'https://docs.google.com/presentation/d/1t6ybE7eker8AXsbI9vwUVQv5gRZY8AnOfMjV3stvg24/edit?usp=sharing',
      gtagEvent: 'c4_sponsors_dossier_en',
    ),
  ],
  sponsorTiers: [
    (
      titleKey: 'sponsors.platinumSponsors',
      size: SponsorTierSize.platinum,
      sponsors: [
        (
          name: 'Flutter',
          logoUrl:
              'https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1280px-Google-flutter-logo.svg.png',
          website: 'https://flutter.dev',
        ),
      ],
    ),
  ],
);
