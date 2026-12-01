import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/speaker_dialog.dart';
import '../components/ui/card.dart';
import '../data/data.dart';
import '../data/models.dart';
import '../l10n/locale.dart';

class Speakers2025 extends StatefulComponent {
  const Speakers2025({super.key});

  @override
  State<Speakers2025> createState() => _Speakers2025State();
}

class _Speakers2025State extends State<Speakers2025> {
  Speaker? _selected;

  @override
  Component build(BuildContext context) {
    return section(id: 'speakers', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            .text(context.t('speakers2025.title')),
          ]),
          p(classes: 'max-w-2xl text-muted-foreground text-lg', [.text(context.t('speakers2025.subtitle'))]),
        ]),
        div(classes: 'grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8', [
          for (final speaker in speakers)
            Card(
              key: ValueKey(speaker.name),
              classes:
                  'overflow-hidden group cursor-pointer transition-all hover:shadow-xl hover:-translate-y-2 flex flex-col',
              onClick: () => setState(() => _selected = speaker),
              [
                div(classes: 'p-0', [
                  img(
                    src: speaker.avatarUrl,
                    alt: speaker.name,
                    width: 400,
                    height: 400,
                    classes:
                        'w-full h-auto aspect-square object-cover object-center transition-transform group-hover:scale-105',
                  ),
                ]),
                // CardFooter classes merged by hand.
                div(classes: 'flex flex-col items-start p-4 bg-secondary/30 flex-grow', [
                  h3(classes: 'font-bold font-headline text-lg', [.text(speaker.name)]),
                  p(classes: 'text-sm text-primary', [.text(speaker.title)]),
                  p(classes: 'text-sm text-muted-foreground', [.text(speaker.company)]),
                ]),
              ],
            ),
          if (speakers.length <= 1)
            // Card classes merged by hand (bg-card -> bg-secondary/50).
            div(
              classes:
                  'rounded-lg border text-card-foreground shadow-sm flex items-center justify-center border-2 border-dashed bg-secondary/50',
              [
                div(classes: 'text-center text-muted-foreground p-6', [
                  lucide.UserPlus(classes: 'h-12 w-12 mx-auto mb-4 text-primary'),
                  h3(classes: 'font-bold font-headline text-lg text-foreground', [
                    .text(context.t('speakers2025.moreSpeakers')),
                  ]),
                  p([.text(context.t('speakers2025.workingOnIt'))]),
                ]),
              ],
            ),
        ]),
      ]),
      SpeakerDialog(speaker: _selected, onClose: () => setState(() => _selected = null)),
    ]);
  }
}
