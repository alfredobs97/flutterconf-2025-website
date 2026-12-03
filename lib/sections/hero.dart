import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/icons/social_icons.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../layout/header.dart' show editionLabel;
import '../utils/analytics.dart';

const _primaryCta =
    'inline-flex h-12 items-center justify-center gap-2 rounded-full bg-white px-6 text-base font-semibold text-slate-950 shadow-lg shadow-black/20 transition hover:bg-white/90 [&_svg]:size-5';
const _secondaryCta =
    'inline-flex h-12 items-center justify-center gap-2 rounded-full border border-white/25 bg-white/10 px-6 text-base font-semibold text-white backdrop-blur-md transition hover:bg-white/20 [&_svg]:size-5';
const _socialLink =
    'inline-flex h-11 w-11 items-center justify-center rounded-full border border-white/20 bg-white/5 text-white/80 backdrop-blur-md transition hover:bg-white/15 hover:text-white';

/// Hero of an [Edition]: status badge, title, the call to action that fits its status and a row of
/// key facts (date, location and formats).
///
/// It starts under the sticky header (`-mt-20`), which stays transparent with white text over it.
class Hero extends StatelessComponent {
  const Hero(this.edition, {super.key});

  final Edition edition;

  bool get _stayTuned => !edition.isPast && edition.registerUrl == null;

  @override
  Component build(BuildContext context) {
    final location = context.tOrNull(edition.k('hero.location'));
    final formats = context.tList(edition.k('hero.formats')).cast<Map<String, Object?>>();
    final stayTunedText = _stayTuned ? context.tOrNull(edition.k('hero.stayTunedText')) : null;

    return section(
      id: 'home',
      classes:
          'relative isolate -mt-20 flex min-h-[680px] items-end overflow-hidden bg-slate-950 py-0 text-white md:min-h-[90vh]',
      [
        img(
          src: edition.heroImage,
          alt: context.t('site.name'),
          classes: 'absolute inset-0 -z-20 h-full w-full object-cover',
        ),
        div(classes: 'absolute inset-0 -z-10 bg-gradient-to-t from-slate-950 via-slate-950/75 to-slate-950/40', []),
        div(classes: 'absolute inset-0 -z-10 bg-gradient-to-r from-primary/60 via-primary/10 to-transparent', []),
        div(classes: 'container mx-auto px-4 pt-40 pb-10 md:px-6 md:pb-14', [
          div(classes: 'max-w-4xl', [
            _badge(context),
            h1(
              classes:
                  'mt-6 font-headline text-5xl font-extrabold leading-[0.95] tracking-tight sm:text-7xl md:text-8xl',
              [
                span(classes: 'block', [.text(context.t('site.name'))]),
                span(
                  classes: 'block bg-gradient-to-r from-sky-300 via-cyan-200 to-white bg-clip-text text-transparent',
                  [
                    .text('${edition.year}'),
                  ],
                ),
              ],
            ),
            p(classes: 'mt-6 max-w-2xl text-lg text-white/80 md:text-2xl', [
              .text(context.t(edition.k('hero.subtitle'))),
            ]),
            if (stayTunedText != null)
              p(classes: 'mt-3 max-w-2xl text-base text-white/60 md:text-lg', [.text(stayTunedText)]),
            div(classes: 'mt-10 flex flex-wrap items-center gap-3', _callToAction(context)),
          ]),
          div(
            classes: 'mt-14 flex flex-wrap items-end gap-x-12 gap-y-6 border-t border-white/15 pt-8 md:mt-20',
            [
              _fact(lucide.Calendar(classes: 'h-4 w-4'), context.t('hero.when'), [
                .text(context.t(edition.k('hero.date'))),
              ]),
              if (location != null)
                _fact(lucide.MapPin(classes: 'h-4 w-4'), context.t('hero.where'), [_location(location)]),
              for (final format in formats)
                _fact(lucide.Users(classes: 'h-4 w-4'), '${format['label']}', [.text('${format['audience']}')]),
              // "Stay tuned" asks to follow the social networks.
              if (_stayTuned) _socialLinks(),
            ],
          ),
        ]),
      ],
    );
  }

  /// Registration open or "Stay tuned" (with a pulsing dot) for an upcoming edition, the edition label for a past one.
  Component _badge(BuildContext context) {
    final label = edition.isPast
        ? editionLabel(context, edition.year)
        : context.t(_stayTuned ? 'hero.stayTuned' : 'hero.registrationOpen');
    return span(
      classes:
          'inline-flex items-center gap-2 rounded-full border border-white/20 bg-white/10 px-4 py-1.5 text-sm font-semibold backdrop-blur-md',
      [
        if (edition.isPast)
          span(classes: 'h-2 w-2 rounded-full bg-white/60', [])
        else
          span(classes: 'relative flex h-2.5 w-2.5', [
            span(classes: 'absolute inline-flex h-full w-full animate-ping rounded-full bg-accent opacity-75', []),
            span(classes: 'relative inline-flex h-2.5 w-2.5 rounded-full bg-accent', []),
          ]),
        .text(label),
      ],
    );
  }

  /// Upcoming with registration open: register button. Upcoming without registration: link to the latest
  /// past edition and to the sponsors section. Past: talks and photo albums.
  List<Component> _callToAction(BuildContext context) {
    if (edition.isPast) {
      final talksUrl = edition.talksUrl;
      return [
        if (talksUrl != null)
          _externalLink(talksUrl, _primaryCta, track: () => Analytics.watchTalks(edition.year, ClickSource.hero), [
            lucide.Play(classes: 'h-5 w-5'),
            .text(context.t('pastEvent.watchTalks')),
          ]),
        for (final album in edition.albums)
          _externalLink(
            album.url,
            _secondaryCta,
            track: () => Analytics.viewAlbum(edition.year, album.labelKey, ClickSource.hero),
            [
              lucide.Camera(classes: 'h-5 w-5'),
              .text(context.t(album.labelKey)),
            ],
          ),
      ];
    }

    final registerUrl = edition.registerUrl;
    if (registerUrl != null) {
      return [
        _externalLink(
          '$registerUrl?usp=header',
          _primaryCta,
          track: () => Analytics.register(edition.year, ClickSource.hero),
          [
            .text(context.t('hero.register')),
            lucide.ArrowRight(classes: 'h-5 w-5'),
          ],
        ),
      ];
    }

    final previous = latestPastEdition;
    return [
      a(
        href: previous.path,
        classes: _primaryCta,
        events: trackClick(() => Analytics.viewEdition(previous.year, ClickSource.hero)),
        [
          .text(context.t('pastEvent.viewEdition').replaceAll('{year}', '${previous.year}')),
          lucide.ArrowRight(classes: 'h-5 w-5'),
        ],
      ),
      if (edition.sponsorDossiers.isNotEmpty)
        a(
          href: '${pagePathOf(edition)}#sponsors',
          classes: _secondaryCta,
          events: trackClick(() => Analytics.sponsorCta(edition.year)),
          [.text(context.t('hero.sponsorCta'))],
        ),
    ];
  }

  static Component _fact(Component icon, String label, List<Component> value) {
    return div([
      div(classes: 'flex items-center gap-2 text-xs font-semibold uppercase tracking-[0.2em] text-white/50', [
        icon,
        .text(label),
      ]),
      div(classes: 'mt-2 text-lg font-semibold text-white md:text-xl', value),
    ]);
  }

  static Component _externalLink(
    String href,
    String classes,
    List<Component> children, {
    required void Function() track,
  }) {
    return a(
      href: href,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: classes,
      events: trackClick(track),
      children,
    );
  }

  Component _location(String location) {
    final mapsUrl = edition.mapsUrl;
    if (mapsUrl == null) return .text(location);
    return a(
      href: mapsUrl,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: 'underline decoration-white/30 underline-offset-4 transition-colors hover:decoration-white',
      [.text(location)],
    );
  }

  Component _socialLinks() {
    return div(classes: 'flex items-center gap-2 sm:ml-auto', [
      _socialLinkTo(
        'x',
        'https://x.com/flutterconfes',
        'Twitter de FlutterConf ES',
        const Twitter(classes: 'h-5 w-5'),
      ),
      _socialLinkTo(
        'linkedin',
        'https://www.linkedin.com/company/flutterconf-es',
        'LinkedIn de FlutterConf ES',
        const Linkedin(classes: 'h-5 w-5'),
      ),
      _socialLinkTo(
        'instagram',
        'https://www.instagram.com/flutterconfdev/',
        'Instagram de FlutterConf ES',
        const Instagram(classes: 'h-5 w-5'),
      ),
    ]);
  }

  static Component _socialLinkTo(String network, String href, String label, Component icon) {
    return a(
      href: href,
      events: trackClick(() => Analytics.socialClick(network, ClickSource.hero)),
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer', 'aria-label': label},
      classes: _socialLink,
      [icon],
    );
  }
}
