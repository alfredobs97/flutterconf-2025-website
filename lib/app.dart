import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'editions/registry.dart';
import 'pages/about_us_page.dart';
import 'pages/code_of_conduct_page.dart';
import 'pages/community_page.dart';
import 'pages/edition_2025_page.dart';
import 'pages/edition_page.dart';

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
          Route(
            path: '/',
            title: currentEdition.title,
            builder: (context, state) => EditionPage(year: currentEdition.year),
          ),
          // One route per past edition: `/2025` keeps its hand-written page, the rest reuse EditionPage.
          for (final edition in pastEditions)
            Route(
              path: edition.path,
              title: edition.title,
              builder: (context, state) =>
                  edition.hasCustomPage ? const Edition2025Page() : EditionPage(year: edition.year),
            ),
          Route(path: '/about-us', title: currentEdition.title, builder: (context, state) => const AboutUsPage()),
          Route(
            path: '/community',
            title: currentEdition.title,
            builder: (context, state) => const CommunityPage(),
          ),
          Route(
            path: '/code-of-conduct',
            title: currentEdition.title,
            builder: (context, state) => const CodeOfConductPage(),
          ),
        ],
      ),
    ]);
  }
}
