import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../l10n/locale.dart';
import 'footer.dart';
import 'header.dart';

/// Page shell: locale provider + header + `<main>` + footer.
///
/// Every `@client` page returns `SiteLayout(path: '/route', [sections...])` so that the
/// whole tree is hydrated and header, content and footer share the same [LocaleScope].
class SiteLayout extends StatelessComponent {
  const SiteLayout(this.children, {required this.path, super.key});

  /// Current route, e.g. `/`, `/2025`, `/about-us`.
  final String path;

  /// Page content, rendered inside `<main class="flex-1">`.
  final List<Component> children;

  @override
  Component build(BuildContext context) {
    return LocaleProvider(
      child: div(classes: 'relative flex min-h-dvh flex-col bg-background', [
        Header(path: path),
        main_(classes: 'flex-1', children),
        const Footer(),
      ]),
    );
  }
}
