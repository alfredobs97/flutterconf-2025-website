import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'editions/registry.dart';
import 'pages/about_us_page.dart';
import 'pages/code_of_conduct_page.dart';
import 'pages/community_page.dart';
import 'pages/edition_2025_page.dart';
import 'pages/edition_page.dart';
import 'seo.dart';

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
            title: seoTitle(currentEdition.k('seo')),
            builder: (context, state) => .fragment([
              Seo(path: '/', seoKey: currentEdition.k('seo'), edition: currentEdition),
              EditionPage(year: currentEdition.year),
            ]),
          ),
          // One route per past edition: `/2025` keeps its hand-written page, the rest reuse EditionPage.
          for (final edition in pastEditions)
            Route(
              path: edition.path,
              title: seoTitle(edition.k('seo')),
              builder: (context, state) => .fragment([
                Seo(path: edition.path, seoKey: edition.k('seo'), edition: edition),
                edition.hasCustomPage ? const Edition2025Page() : EditionPage(year: edition.year),
              ]),
            ),
          Route(
            path: '/about-us',
            title: seoTitle('seo.aboutUs'),
            builder: (context, state) => const .fragment([
              Seo(path: '/about-us', seoKey: 'seo.aboutUs'),
              AboutUsPage(),
            ]),
          ),
          Route(
            path: '/community',
            title: seoTitle('seo.community'),
            builder: (context, state) => const .fragment([
              Seo(path: '/community', seoKey: 'seo.community'),
              CommunityPage(),
            ]),
          ),
          Route(
            path: '/code-of-conduct',
            title: seoTitle('seo.codeOfConduct'),
            builder: (context, state) => const .fragment([
              Seo(path: '/code-of-conduct', seoKey: 'seo.codeOfConduct'),
              CodeOfConductPage(),
            ]),
          ),
        ],
      ),
    ]);
  }
}
