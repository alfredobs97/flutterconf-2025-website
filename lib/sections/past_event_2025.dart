import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../l10n/locale.dart';

class PastEvent2025 extends StatelessComponent {
  const PastEvent2025({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'past-event', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'grid md:grid-cols-2 gap-12 items-center', [
          div(classes: 'order-2 md:order-1', [
            div(classes: 'relative h-96 rounded-lg overflow-hidden shadow-xl', [
              img(
                src:
                    'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753554068/48952580842_785e732a06_c_mcnurg.jpg',
                alt: 'Foto del evento de 2019',
                classes: 'absolute inset-0 h-full w-full object-cover',
              ),
            ]),
          ]),
          div(classes: 'order-1 md:order-2 space-y-4', [
            h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
              .text(context.t('pastEvent.title2019')),
            ]),
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('pastEvent.description2019Part1'))]),
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('pastEvent.description2019Part2'))]),
            a(
              href: '/about-us',
              classes: buttonClasses(variant: .outline),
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
