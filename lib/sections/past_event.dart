import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../l10n/locale.dart';

class PastEvent extends StatelessComponent {
  const PastEvent({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'past-event', classes: 'py-16', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        // 2025 Edition - Featured
        div(classes: 'mb-20', [
          div(classes: 'text-center mb-12', [
            h2(classes: 'text-4xl font-headline font-bold tracking-tight sm:text-5xl mb-4', [
              a(href: '#past-event', classes: 'hover:text-primary transition-colors', [
                .text(context.t('pastEvent.title2025')),
              ]),
            ]),
            p(classes: 'text-xl text-muted-foreground max-w-2xl mx-auto', [
              .text(context.t('pastEvent.subtitle2025')),
            ]),
          ]),
          div(
            classes:
                'grid md:grid-cols-2 gap-8 items-center bg-gradient-to-br from-primary/5 to-accent/5 p-8 rounded-2xl border border-primary/10',
            [
              div(classes: 'space-y-6', [
                div(classes: 'space-y-4', [
                  h3(classes: 'text-2xl font-bold', [.text(context.t('pastEvent.reliveTitle'))]),
                  p(classes: 'text-muted-foreground text-lg', [.text(context.t('pastEvent.reliveDescription'))]),
                ]),
                div(classes: 'flex flex-col sm:flex-row gap-4', [
                  a(
                    href: 'https://youtube.com/playlist?list=PL9STRpNoMOOucYE4Ry96ydpJ8BplQxRX8',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer'},
                    classes: buttonClasses(
                      size: ButtonSize.lg,
                      className: 'bg-primary hover:bg-primary/90 font-semibold',
                    ),
                    [
                      .text('${context.t('pastEvent.watchTalks')} '),
                      lucide.ArrowRight(classes: 'ml-2 h-5 w-5'),
                    ],
                  ),
                  a(
                    href: 'https://www.flickr.com/photos/145521657@N07/albums/72177720329848772/with/54874401078/',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer'},
                    classes: buttonClasses(
                      size: ButtonSize.lg,
                      variant: ButtonVariant.outline,
                      className: 'font-semibold',
                    ),
                    [.text(context.t('pastEvent.viewAlbum'))],
                  ),
                ]),
              ]),
              div(classes: 'relative h-80 rounded-xl overflow-hidden shadow-2xl', [
                img(
                  src:
                      'https://res.cloudinary.com/dxifmrvbs/image/upload/v1764417475/54874401078_cc28e85840_b_bila6r.jpg',
                  alt: 'FlutterConf España 2025',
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
