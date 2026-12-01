import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../editions/edition.dart';
import '../l10n/locale.dart';

/// Featured block of the latest past [edition] (shown on the home page) plus the 2019 origin story.
class PastEvent extends StatelessComponent {
  const PastEvent(this.edition, {super.key});

  final Edition edition;

  static Component _externalLink(String href, String classes, List<Component> children) {
    return a(
      href: href,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: classes,
      children,
    );
  }

  @override
  Component build(BuildContext context) {
    final talksUrl = edition.talksUrl;
    final outline = buttonClasses(size: ButtonSize.lg, variant: ButtonVariant.outline, className: 'font-semibold');
    return section(id: 'past-event', classes: 'py-16', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        // Latest past edition - Featured
        div(classes: 'mb-20', [
          div(classes: 'text-center mb-12', [
            h2(classes: 'text-4xl font-headline font-bold tracking-tight sm:text-5xl mb-4', [
              a(href: '/#past-event', classes: 'hover:text-primary transition-colors', [
                .text('${context.t('site.name')} ${edition.year}'),
              ]),
            ]),
            p(classes: 'text-xl text-muted-foreground max-w-2xl mx-auto', [
              .text(context.t(edition.k('recap.subtitle'))),
            ]),
          ]),
          div(
            classes:
                'grid md:grid-cols-2 gap-8 items-center bg-gradient-to-br from-primary/5 to-accent/5 p-8 rounded-2xl border border-primary/10',
            [
              div(classes: 'space-y-6', [
                div(classes: 'space-y-4', [
                  h3(classes: 'text-2xl font-bold', [.text(context.t(edition.k('recap.title')))]),
                  p(classes: 'text-muted-foreground text-lg', [.text(context.t(edition.k('recap.description')))]),
                ]),
                div(classes: 'flex flex-wrap gap-4', [
                  if (talksUrl != null)
                    _externalLink(
                      talksUrl,
                      buttonClasses(size: ButtonSize.lg, className: 'bg-primary hover:bg-primary/90 font-semibold'),
                      [
                        .text('${context.t('pastEvent.watchTalks')} '),
                        lucide.ArrowRight(classes: 'ml-2 h-5 w-5'),
                      ],
                    ),
                  a(href: edition.path, classes: outline, [
                    .text(context.t('pastEvent.viewEdition').replaceAll('{year}', '${edition.year}')),
                  ]),
                  for (final album in edition.albums)
                    _externalLink(album.url, outline, [
                      lucide.Camera(classes: 'mr-2 h-5 w-5'),
                      .text(context.t(album.labelKey)),
                    ]),
                ]),
              ]),
              div(classes: 'relative h-80 rounded-xl overflow-hidden shadow-2xl', [
                img(
                  src: edition.coverImage ?? edition.heroImage,
                  alt: edition.title,
                  classes: 'absolute inset-0 h-full w-full object-cover',
                ),
              ]),
            ],
          ),
        ]),
        // 2019 Edition - Origin Story
        div(classes: 'grid md:grid-cols-2 gap-12 items-center', [
          div(classes: 'relative h-96 rounded-xl overflow-hidden shadow-xl', [
            img(
              src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753554068/48952580842_785e732a06_c_mcnurg.jpg',
              alt: 'FlutterConf España 2019',
              classes: 'absolute inset-0 h-full w-full object-cover',
            ),
          ]),
          div(classes: 'space-y-4', [
            h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
              .text(context.t('pastEvent.title2019')),
            ]),
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('pastEvent.description2019Part1'))]),
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('pastEvent.description2019Part2'))]),
            a(
              href: '/about-us',
              classes: buttonClasses(variant: ButtonVariant.outline),
              [
                .text('${context.t('pastEvent.learnMore')} '),
                lucide.ArrowRight(classes: 'ml-2 h-4 w-4'),
              ],
            ),
          ]),
        ]),
      ]),
    ]);
  }
}
