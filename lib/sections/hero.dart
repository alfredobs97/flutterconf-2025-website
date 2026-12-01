import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/icons/social_icons.dart';
import '../components/ui/button.dart';
import '../editions/edition.dart';
import '../l10n/locale.dart';

/// Hero of an [Edition]: title, date/location and the call to action that fits its status.
class Hero extends StatelessComponent {
  const Hero(this.edition, {super.key});

  final Edition edition;

  @override
  Component build(BuildContext context) {
    final location = context.tOrNull(edition.k('hero.location'));
    final formats = context.tList(edition.k('hero.formats'));
    final registerUrl = edition.registerUrl;

    return section(
      id: 'home',
      classes: 'relative w-full h-[80vh] min-h-[800px] flex items-start justify-center text-center text-white pt-24',
      [
        div(classes: 'absolute inset-0 bg-primary/80 z-10', []),
        img(
          src: edition.heroImage,
          alt: 'Speakers on stage at FlutterConf',
          classes: 'absolute inset-0 h-full w-full object-cover',
        ),
        div(classes: 'relative z-20 container mx-auto px-4 md:px-6', [
          div(classes: 'flex flex-col items-center space-y-8', [
            div(classes: 'space-y-4', [
              h1(
                classes: 'text-5xl font-black tracking-tighter sm:text-6xl md:text-7xl lg:text-8xl',
                styles: Styles(raw: {'font-family': '"Plus Jakarta Sans", sans-serif'}),
                [.text('${context.t('site.name')} ${edition.year}')],
              ),
              p(classes: 'max-w-[800px] mx-auto text-xl md:text-2xl text-gray-200 font-light', [
                .text(context.t(edition.k('hero.subtitle'))),
              ]),
            ]),
            div(classes: 'flex flex-col gap-6 w-full max-w-3xl mx-auto', [
              div(
                classes:
                    'flex flex-col sm:flex-row items-center justify-center gap-4 text-lg font-medium bg-white/10 backdrop-blur-md py-4 px-8 rounded-full border border-white/20',
                [
                  div(classes: 'flex items-center gap-2', [
                    lucide.Calendar(classes: 'h-5 w-5 text-accent'),
                    span([.text(context.t(edition.k('hero.date')))]),
                  ]),
                  if (location != null) ...[
                    div(classes: 'hidden sm:block text-white/30', [.text('|')]),
                    _location(location),
                  ],
                ],
              ),
              if (formats.isNotEmpty)
                div(classes: 'grid grid-cols-1 sm:grid-cols-2 gap-4 text-base font-medium', [
                  for (final format in formats.cast<Map<String, Object?>>())
                    div(
                      classes:
                          'bg-black/40 backdrop-blur-sm p-4 rounded-xl border border-white/10 flex flex-col items-center gap-1 hover:bg-black/50 transition-colors',
                      [
                        span(classes: 'text-accent font-bold uppercase tracking-wider text-sm', [
                          .text('${format['label']}'),
                        ]),
                        span([.text('${format['audience']}')]),
                      ],
                    ),
                ]),
            ]),
            div(classes: 'flex flex-col items-center gap-8 mt-4', [
              if (registerUrl != null)
                a(
                  href: '$registerUrl?usp=header',
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  classes: buttonClasses(
                    size: ButtonSize.lg,
                    className:
                        'bg-white text-black hover:bg-white/90 font-bold text-lg py-8 px-12 rounded-full shadow-[0_0_20px_rgba(255,255,255,0.3)] transition-all hover:scale-105 active:scale-95',
                  ),
                  [.text(context.t('hero.register'))],
                ),
              _socialLinks(),
            ]),
          ]),
        ]),
      ],
    );
  }

  Component _location(String location) {
    const classes = 'flex items-center gap-2 hover:text-accent transition-colors';
    final content = [
      lucide.MapPin(classes: 'h-5 w-5 text-accent'),
      span([.text(location)]),
    ];
    final mapsUrl = edition.mapsUrl;
    if (mapsUrl == null) return div(classes: 'flex items-center gap-2', content);
    return a(
      href: mapsUrl,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: classes,
      content,
    );
  }

  Component _socialLinks() {
    return div(classes: 'flex items-center gap-6', [
      a(
        href: 'https://x.com/flutterconfes',
        target: Target.blank,
        attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Twitter de FlutterConf ES'},
        classes: 'text-white/70 hover:text-white hover:scale-110 transition-all',
        [const Twitter(classes: 'h-6 w-6')],
      ),
      a(
        href: 'https://www.linkedin.com/company/flutterconf-es',
        target: Target.blank,
        attributes: {'rel': 'noopener noreferrer', 'aria-label': 'LinkedIn de FlutterConf ES'},
        classes: 'text-white/70 hover:text-white hover:scale-110 transition-all',
        [const Linkedin(classes: 'h-6 w-6')],
      ),
      a(
        href: 'https://www.instagram.com/flutterconfdev/',
        target: Target.blank,
        attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Instagram de FlutterConf ES'},
        classes: 'text-white/70 hover:text-white hover:scale-110 transition-all',
        [const Instagram(classes: 'h-6 w-6')],
      ),
    ]);
  }
}
