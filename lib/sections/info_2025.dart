import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/accordion.dart';
import '../components/ui/card.dart';
import '../l10n/locale.dart';

class Info2025 extends StatelessComponent {
  const Info2025({super.key});

  @override
  Component build(BuildContext context) {
    final faqItems = context.tList('info2025.faq');
    return section(id: 'info', classes: 'bg-secondary/30', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            .text(context.t('info2025.title')),
          ]),
        ]),
        div(classes: 'grid md:grid-cols-2 gap-8 mb-12', [
          Card([
            // CardHeader classes merged by hand (flex-col -> flex-row).
            div(classes: 'space-y-1.5 p-6 flex flex-row items-center gap-4', [
              lucide.MapPin(classes: 'h-8 w-8 text-primary'),
              CardTitle([.text(context.t('info2025.venueTitle'))]),
            ]),
            CardContent(classes: 'text-left', [
              p(classes: 'font-semibold text-foreground', [.text(context.t('info2025.venueName'))]),
              a(
                href:
                    'https://www.google.com/maps/place/E.T.S.+Ingenier%C3%ADa+de+Telecomunicaci%C3%B3n/@36.7154231,-4.4807153,17z/data=!3m1!4b1!4m6!3m5!1s0xd72f792a7e1178f:0x539e8d2be2651535!8m2!3d36.7154231!4d-4.4781404!16s%2Fg%2F1s05p4vkg?entry=ttu&g_ep=EgoyMDI1MDkwOC4wIKXMDSoASAFQAw%3D%3D',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                classes: 'text-muted-foreground hover:text-primary transition-colors',
                [.text(context.t('info2025.venueAddress'))],
              ),
            ]),
          ]),
          Card([
            div(classes: 'space-y-1.5 p-6 flex flex-row items-center gap-4', [
              lucide.ShieldCheck(classes: 'h-8 w-8 text-primary'),
              CardTitle([.text(context.t('info2025.codeOfConductTitle'))]),
            ]),
            CardContent([
              p(classes: 'text-muted-foreground', [
                .text('${context.t('info2025.codeOfConductText')} '),
                a(
                  href: '/code-of-conduct',
                  classes: 'text-primary underline hover:no-underline',
                  [.text(context.t('info2025.codeOfConductLink'))],
                ),
                .text('.'),
              ]),
            ]),
          ]),
        ]),
        div([
          h3(classes: 'text-2xl font-headline font-bold text-center mb-8', [
            .text(context.t('info2025.faqTitle')),
          ]),
          Accordion(classes: 'w-full max-w-3xl mx-auto', [
            for (final (index, raw) in faqItems.indexed)
              AccordionItem('item-$index', key: ValueKey(index), [
                // font-semibold! overrides the trigger's base font-medium (no tailwind-merge).
                AccordionTrigger(classes: 'text-left font-semibold!', [.text('${(raw as Map)['question']}')]),
                AccordionContent(classes: 'text-muted-foreground', [.text('${raw['answer']}')]),
              ]),
          ]),
        ]),
      ]),
    ]);
  }
}
