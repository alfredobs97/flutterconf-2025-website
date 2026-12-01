import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'pages/about_us_page.dart';
import 'pages/code_of_conduct_page.dart';
import 'pages/community_page.dart';
import 'pages/edition_2025_page.dart';
import 'pages/home_page.dart';

/// Root component. Only built on the server (pre-rendering); each route renders a
/// `@client` page component that is hydrated in the browser.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return .fragment([
      const Document.html(attributes: {'class': 'scroll-smooth'}),
      const Document.body(attributes: {'class': 'font-body antialiased'}),
      Router(
        routes: [
          Route(path: '/', title: 'FlutterConf España 2026', builder: (context, state) => const HomePage()),
          Route(path: '/2025', title: 'FlutterConf España 2026', builder: (context, state) => const Edition2025Page()),
          Route(path: '/about-us', title: 'FlutterConf España 2026', builder: (context, state) => const AboutUsPage()),
          Route(
            path: '/community',
            title: 'FlutterConf España 2026',
            builder: (context, state) => const CommunityPage(),
          ),
          Route(
            path: '/code-of-conduct',
            title: 'FlutterConf España 2026',
            builder: (context, state) => const CodeOfConductPage(),
          ),
        ],
      ),
    ]);
  }
}
