import 'edition.dart';

/// 2027 edition (Málaga, May 13-15). The main day is at GSEC Málaga, the venue partner; the side events at other
/// locations, the call for speakers and registration are still to be announced.
const edition2027 = Edition(
  year: 2027,
  status: EditionStatus.upcoming,
  startDate: '2027-05-13',
  endDate: '2027-05-15',
  heroImage: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1796167555/Flutter_Conf-234_1_1_evcz1w.jpg',
  sponsorDossiers: [
    (
      labelKey: 'sponsors.viewDossierEn',
      url: 'https://docs.google.com/presentation/d/1t6ybE7eker8AXsbI9vwUVQv5gRZY8AnOfMjV3stvg24/edit?usp=sharing',
      gtagEvent: 'c4_sponsors_dossier_en',
    ),
  ],
  venues: [
    (
      labelKey: 'edition2027.info.venuePartner',
      name: 'Google Safety Engineering Center Málaga',
      locationKey: 'edition2027.info.venueLocation',
      logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1769420206/gsec_ig6vkp.png',
      logoAlt: 'Google Safety Engineering Center Málaga Logo',
      mapsUrl: 'https://maps.app.goo.gl/M97HgC2hcrkPEymn6',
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
