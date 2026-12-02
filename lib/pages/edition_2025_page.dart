import 'package:jaspr/jaspr.dart';

import '../layout/site_layout.dart';
import '../sections/about.dart';
import '../sections/agenda_2025.dart';
import '../sections/contact.dart';
import '../sections/hero_2025.dart';
import '../sections/info_2025.dart';
import '../sections/past_event_2025.dart';
import '../sections/speakers_2025.dart';
import '../sections/sponsors_2025.dart';

@client
class Edition2025Page extends StatelessComponent {
  const Edition2025Page({super.key});

  @override
  Component build(BuildContext context) {
    return const SiteLayout(path: '/2025', [
      Hero2025(),
      About(pagePath: '/2025'),
      Speakers2025(),
      Agenda2025(),
      PastEvent2025(),
      Sponsors2025(),
      Info2025(),
      Contact(pagePath: '/2025'),
    ]);
  }
}
