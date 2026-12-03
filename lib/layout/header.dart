import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../components/ui/dropdown_menu.dart';
import '../components/ui/sheet.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';
import '../utils/browser.dart';
import '../utils/cn.dart';
import 'language_switcher.dart';

const _logoUrl = 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753553212/tliFrVJi_400x400_v0nnvh.jpg';

/// Menu label of a past edition, e.g. `Edición 2026` / `2026 Edition`.
String editionLabel(BuildContext context, int year) => context.t('header.edition').replaceAll('{year}', '$year');

/// Anchors point to sections of the current edition's home page.
final _navLinks = [
  (href: '#about', labelKey: 'header.about'),
  (href: '/about-us', labelKey: 'header.ourHistory'),
  if (currentEdition.agenda.isNotEmpty) (href: '#agenda', labelKey: 'header.agenda'),
  (href: '#sponsors', labelKey: 'header.sponsors'),
  (href: '#contact', labelKey: 'header.contact'),
];

/// Sticky header. [path] is the current route (`/`, `/2025`, ...).
class Header extends StatefulComponent {
  const Header({required this.path, super.key});

  final String path;

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  bool _isScrolled = false;
  bool _menuOpen = false;
  Unsubscribe? _unsubscribeScroll;

  bool get _isHome => component.path == '/';

  /// The page starts with the dark edition hero (home and past editions rendered by `EditionPage`).
  bool get _overHero => _isHome || pastEditions.any((e) => !e.hasCustomPage && e.path == component.path);

  /// Transparent header with white text, while it sits over the hero.
  bool get _onDark => _overHero && !_isScrolled;

  /// Registration of the current edition, hidden on past edition pages and while it is closed.
  String? get _registerUrl {
    final isPastEditionPage = pastEditions.any((e) => e.path == component.path);
    return isPastEditionPage ? null : currentEdition.registerUrl;
  }

  @override
  void initState() {
    super.initState();
    _unsubscribeScroll = addScrollListener(_onScroll);
    // The page may load already scrolled (reload or #anchor): the header must not stay transparent over content.
    Future<void>.microtask(() {
      if (mounted) _onScroll(scrollY());
    });
  }

  void _onScroll(double y) {
    final scrolled = y > 10;
    if (scrolled != _isScrolled) setState(() => _isScrolled = scrolled);
  }

  @override
  void dispose() {
    _unsubscribeScroll?.call();
    super.dispose();
  }

  /// Closes the sheet after the browser handled the click: removing the `<a>` synchronously
  /// would cancel its default navigation.
  void _closeMenuAfterNavigation() {
    Future<void>.delayed(const Duration(milliseconds: 50), () {
      if (mounted) setState(() => _menuOpen = false);
    });
  }

  String _linkHref(String href) {
    if (href.startsWith('/')) return href;
    if (_isHome) return href;
    return '/$href';
  }

  /// "Ediciones" dropdown with every past edition. Its items are plain links (full page navigation), and
  /// they only exist while the menu is open: the footer holds the crawlable links to the same pages.
  Component _editionsMenu(BuildContext context) {
    return DropdownMenu([
      DropdownMenuTrigger(
        classes: cn(['inline-flex items-center gap-1', _navLinkClasses]),
        [.text(context.t('header.editions')), lucide.ChevronDown(classes: 'h-4 w-4')],
      ),
      DropdownMenuContent([
        for (final edition in pastEditions)
          a(
            href: edition.path,
            attributes: {'role': 'menuitem'},
            events: trackClick(() => Analytics.viewEdition(edition.year, ClickSource.header)),
            classes:
                'flex select-none items-center rounded-sm px-2 py-1.5 text-sm outline-none transition-colors hover:bg-accent hover:text-accent-foreground',
            [.text(editionLabel(context, edition.year))],
          ),
      ]),
    ]);
  }

  String get _navLinkClasses => _onDark
      ? 'text-sm font-medium text-white/85 transition-colors hover:text-white'
      : 'text-sm font-medium transition-colors hover:text-primary';

  Component _logo(BuildContext context) {
    return .fragment([
      img(
        src: _logoUrl,
        alt: 'FlutterConf Logo',
        width: 32,
        height: 32,
        classes: 'h-8 w-8 rounded-full',
      ),
      span(classes: 'font-headline', [.text('FlutterConf ES')]),
    ]);
  }

  @override
  Component build(BuildContext context) {
    final registerUrl = _registerUrl;
    // `contents` wrapper: a bare fragment root gets re-ordered (moved after <main>/<footer>) when hydrated.
    return div(classes: 'contents', [
      header(
        classes: cn([
          'sticky top-0 z-50 w-full transition-all duration-300',
          _isScrolled ? 'bg-background/80 backdrop-blur-md border-b' : 'bg-transparent',
          if (_onDark) 'text-white',
        ]),
        [
          div(classes: 'container mx-auto flex h-20 items-center justify-between px-4 md:px-6', [
            a(href: '/', classes: 'flex items-center gap-2 font-bold text-lg', [_logo(context)]),
            nav(classes: 'hidden items-center gap-6 md:flex', [
              for (final link in _navLinks)
                a(href: _linkHref(link.href), classes: _navLinkClasses, [.text(context.t(link.labelKey))]),
              _editionsMenu(context),
            ]),
            div(classes: 'flex items-center gap-4', [
              const LanguageSwitcher(),
              if (registerUrl != null)
                a(
                  href: registerUrl,
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  events: trackClick(() => Analytics.register(currentEdition.year, ClickSource.header)),
                  classes: buttonClasses(className: 'hidden md:inline-flex'),
                  [.text(context.t('hero.register'))],
                ),
              Button(
                variant: ButtonVariant.outline,
                size: ButtonSize.icon,
                classes: cn([
                  'md:hidden',
                  if (_onDark) 'border-white/30 bg-white/10 text-white hover:bg-white/20 hover:text-white',
                ]),
                onClick: () => setState(() => _menuOpen = true),
                [
                  lucide.Menu(classes: 'h-6 w-6'),
                  span(classes: 'sr-only', [.text('Toggle navigation menu')]),
                ],
              ),
            ]),
          ]),
        ],
      ),
      // Sibling of <header> (not a child) so `fixed` is relative to the viewport even with backdrop-blur.
      Sheet(
        open: _menuOpen,
        onOpenChange: (open) => setState(() => _menuOpen = open),
        side: SheetSide.right,
        [
          SheetTitle(classes: 'sr-only', [.text(context.t('header.navigationMenu'))]),
          SheetDescription(classes: 'sr-only', [.text(context.t('header.navigationDescription'))]),
          div(classes: 'grid gap-6 p-6', [
            a(
              href: '/',
              classes: 'flex items-center gap-2 font-bold text-lg',
              events: {'click': (_) => _closeMenuAfterNavigation()},
              [_logo(context)],
            ),
            nav(classes: 'grid gap-4', [
              for (final link in _navLinks)
                a(
                  href: _linkHref(link.href),
                  classes: 'text-base font-medium hover:text-primary transition-colors',
                  events: {'click': (_) => _closeMenuAfterNavigation()},
                  [.text(context.t(link.labelKey))],
                ),
            ]),
            nav(classes: 'grid gap-3', [
              p(classes: 'text-xs font-semibold uppercase tracking-wider text-muted-foreground', [
                .text(context.t('header.editions')),
              ]),
              for (final edition in pastEditions)
                a(
                  href: edition.path,
                  classes: 'text-base font-medium hover:text-primary transition-colors',
                  events: trackClick(() {
                    Analytics.viewEdition(edition.year, ClickSource.mobileMenu);
                    _closeMenuAfterNavigation();
                  }),
                  [.text(editionLabel(context, edition.year))],
                ),
            ]),
            if (registerUrl != null)
              a(
                href: '$registerUrl?usp=header',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                classes: buttonClasses(className: 'w-full'),
                events: trackClick(() {
                  Analytics.register(currentEdition.year, ClickSource.mobileMenu);
                  _closeMenuAfterNavigation();
                }),
                [.text(context.t('hero.register'))],
              ),
          ]),
        ],
      ),
    ]);
  }
}
