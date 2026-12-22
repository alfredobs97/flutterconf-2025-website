import '../data/models.dart';
import 'edition.dart';

const _photo = 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1796167555/Flutter_Conf-234_1_1_evcz1w.jpg';

/// Group photo used for the 2026 block on the home page and in "Nuestra Historia".
const _groupPhoto = 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1796303317/DSC09744_5_cqcd5l.jpg';

/// 2026 edition (Málaga, May 8-9): conference day at GSEC, community day at Innovation Campus.
const edition2026 = Edition(
  year: 2026,
  status: EditionStatus.past,
  startDate: '2026-05-08',
  endDate: '2026-05-09',
  heroImage: _photo,
  coverImage: _groupPhoto,
  mapsUrl: 'https://maps.app.goo.gl/M97HgC2hcrkPEymn6',
  talksUrl: 'https://youtube.com/playlist?list=PL9STRpNoMOOscW3f3Z0BYC4-fwWbHkcKE',
  albums: [
    (labelKey: 'edition2026.albums.students', url: 'https://photos.app.goo.gl/J9JNEr9ZwaM3nwFv7', gtagEvent: null),
    (labelKey: 'edition2026.albums.professionals', url: 'https://photos.app.goo.gl/yBD9FTYcNCZcuc1f6', gtagEvent: null),
  ],
  venues: [
    (
      labelKey: 'edition2026.info.conferenceDay',
      name: 'Google Safety Engineering Center Málaga',
      locationKey: 'edition2026.info.venueLocation',
      logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1769420206/gsec_ig6vkp.png',
      logoAlt: 'Google Safety Engineering Center Málaga Logo',
      mapsUrl: 'https://maps.app.goo.gl/M97HgC2hcrkPEymn6',
    ),
    (
      labelKey: 'edition2026.info.communityDay',
      name: 'Innovation Campus Málaga Terrace',
      locationKey: 'edition2026.info.communityVenueLocation',
      logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775554252/Firma_Digital_qrjlox.png',
      logoAlt: 'Innovation Campus Málaga Logo',
      mapsUrl: 'https://maps.app.goo.gl/oJVUEJ2yWi2JoxqAA',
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
    (
      titleKey: 'sponsors.goldSponsors',
      size: SponsorTierSize.gold,
      sponsors: [
        (
          name: 'Google',
          logoUrl:
              'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/Google_2015_logo.svg/1280px-Google_2015_logo.svg.png',
          website: 'https://google.com',
        ),
        (
          name: 'Widgetbook',
          logoUrl:
              'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775806768/Logo_with_text_for_bright_background_ymudi3.png',
          website: 'https://widgetbook.io',
        ),
        (
          name: 'Shorebird',
          logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758471011/logo_wordmark_c89fo5.png',
          website: 'https://shorebird.dev',
        ),
      ],
    ),
    (
      titleKey: 'sponsors.collaboratorsTitle',
      size: SponsorTierSize.collaborator,
      sponsors: [
        (
          name: 'Netscrapers',
          logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470884/logo_netscrapers_ekzcmj.svg',
          website: 'https://netscrapers.com/',
        ),
        (
          name: 'Serverpod',
          logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759394985/logo-horizontal_gtbby0.png',
          website: 'https://serverpod.dev',
        ),
        (
          name: 'Xtorm',
          logoUrl:
              'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470968/4-XTORM-logoFC-free-standing-grey_upqyow.png',
          website: 'https://www.xtorm.eu/',
        ),
      ],
    ),
  ],
  agenda: _agenda,
);

/// Session titles, speakers and roles are not translated; `descriptionKey` points to `edition2026.agenda.sessions`.
const List<Session> _agenda = [
  Session(
    time: '09:00 - 09:30',
    title: 'Bienvenida y networking',
    type: SessionType.breakSession,
    track: SessionTrack.morning,
  ),
  Session(
    time: '09:30 - 09:45',
    title: 'Opening',
    type: SessionType.event,
    track: SessionTrack.morning,
  ),
  Session(
    time: '09:45 - 10:15',
    title: 'From Uncertainty to Opportunity - Building Your Future with Flutter',
    speaker: 'Ivanna Kaceviča',
    role: 'GDE in Flutter and Dart, Lead Software Engineer at LMT IoT',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203590/Ivanna_aiwigb.png',
    descriptionKey: 'edition2026.agenda.sessions.ivannaDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.morning,
  ),
  Session(
    time: '10:15 - 10:45',
    title: 'De Flutter a Dart Frog: Introducción al backend con Dart',
    speaker: 'Marcos Sevilla',
    role: 'Senior Engineer at Very Good Ventures',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203602/IMG_3910_pqzvma.jpg',
    descriptionKey: 'edition2026.agenda.sessions.marcosDesc',
    language: 'es',
    type: SessionType.session,
    track: SessionTrack.morning,
  ),
  Session(
    time: '10:45 - 11:15',
    title: 'GenUI, dejando la experiencia de usuario en manos de una LLM',
    speaker: 'Juan Delgado',
    role: 'Technical Delivery Lead at Very Good Ventures',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203582/juan_delgado_wp0ivj.jpg',
    descriptionKey: 'edition2026.agenda.sessions.juanDesc',
    language: 'es',
    type: SessionType.session,
    track: SessionTrack.morning,
  ),
  Session(
    time: '11:15 - 11:45',
    title: 'Coffee break',
    type: SessionType.breakSession,
    track: SessionTrack.morning,
  ),
  Session(
    time: '11:45 - 12:45',
    title: 'Taller - Live Coding Apps agénticas',
    speaker: 'Alfredo Bautista',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203898/gde-badge-2-jpeg_jaubcs.jpg',
    descriptionKey: 'edition2026.agenda.sessions.alfredoDesc',
    language: 'es',
    type: SessionType.session,
    track: SessionTrack.morning,
  ),
  Session(
    time: '12:50 - 13:30',
    title: 'Networking Estudiantes',
    type: SessionType.breakSession,
    track: SessionTrack.morning,
  ),
  Session(
    time: '15:00 - 15:30',
    title: 'Doors open and registration',
    type: SessionType.breakSession,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '15:30 - 15:45',
    title: 'Welcome introduction',
    type: SessionType.event,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '15:45 - 16:15',
    title: 'Tree shake everything!',
    speaker: 'Daco Harkes',
    role: 'Senior Software Engineer at Google',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203598/fotoshoot_square_zaiay6.jpg',
    descriptionKey: 'edition2026.agenda.sessions.dacoDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '16:15 - 16:45',
    title: 'A Tale of Two Tests: Flutter A/B Experiments at Different Scales',
    speaker: 'Wiktoria Grochowalska',
    role: 'Flutter Developer at Grupa Pracuj',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203576/Wiktoria_30_mfmpaq.jpg',
    descriptionKey: 'edition2026.agenda.sessions.wiktoriaDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '16:45 - 17:15',
    title: 'Generative SDUI: Orchestrating Dynamic Interfaces with Flutter, Serverpod, and Gemini',
    speaker: 'Victor Carreras',
    role: 'Mobile CTO DCX at Capgemini',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203602/codemotion_nppj49.jpg',
    descriptionKey: 'edition2026.agenda.sessions.victorDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '17:15 - 18:00',
    title: 'Break & networking',
    type: SessionType.breakSession,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '18:00 - 18:30',
    title: 'Teaching coding agents to judge UI',
    speaker: 'Lukas Josefiak',
    role: 'CEO & Co-Founder at Widgetbook',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203581/010-46216da324-LTE-a14f2_ocuo86.jpg',
    descriptionKey: 'edition2026.agenda.sessions.lukasDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '18:30 - 19:00',
    title: 'Multi-Radio Flutter: Architecting Apps with UWB, BLE, and Beyond',
    speaker: 'Ahmed Hamdan',
    role: 'Flutter Unit Head at MaibornWolff GmbH',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203554/Untitled_design_4_eudmtm.png',
    descriptionKey: 'edition2026.agenda.sessions.ahmedDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '19:00 - 19:30',
    title: 'Evolution of flutter_gemma: From a Simple Wrapper to a Cross-Platform AI Engine',
    speaker: 'Sasha Denisov',
    role: 'CTO at Brainform.ai & GDE',
    imageUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775203556/SASHA1_sdybzn.jpg',
    descriptionKey: 'edition2026.agenda.sessions.sashaDesc',
    language: 'en',
    type: SessionType.session,
    track: SessionTrack.afternoon,
  ),
  Session(
    time: '19:30 - 20:30',
    title: 'Closing, Networking and Drinks',
    type: SessionType.event,
    track: SessionTrack.afternoon,
  ),
];
