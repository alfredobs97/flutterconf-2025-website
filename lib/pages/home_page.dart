import 'package:jaspr/jaspr.dart';

import '../layout/site_layout.dart';
import '../sections/about.dart';
import '../sections/agenda.dart';
import '../sections/contact.dart';
import '../sections/hero.dart';
import '../sections/info.dart';
import '../sections/past_event.dart';
import '../sections/sponsors_section.dart';

@client
class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return const SiteLayout(path: '/', [
      Hero(),
      About(),
      SponsorsSection(),
      Agenda(),
      PastEvent(),
      Info(),
      Contact(),
    ]);
  }
}
