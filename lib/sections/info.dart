import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/accordion.dart';
import '../components/ui/card.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';

/// Venues, code of conduct and FAQ of an [Edition].
class Info extends StatelessComponent {
  const Info(this.edition, {super.key});

  final Edition edition;

  @override
  Component build(BuildContext context) {
    final faqItems = context.tList(edition.k('info.faq'));
    final principles = context.tList('info.codeOfConductPrinciples');

    return section(id: 'info', classes: 'bg-secondary/30', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            a(href: '${pagePathOf(edition)}#info', classes: 'hover:text-primary transition-colors', [
              .text(context.t('info.title')),
            ]),
          ]),
        ]),
        div(classes: edition.venues.isEmpty ? 'max-w-3xl mx-auto mb-12' : 'grid md:grid-cols-2 gap-8 mb-12', [
          if (edition.venues.isNotEmpty)
            Card([
              CardHeader(classes: 'flex flex-row items-center gap-4', [
                lucide.MapPin(classes: 'h-8 w-8 text-primary'),
                CardTitle([.text(context.t('info.venueTitle'))]),
              ]),
              CardContent(classes: 'text-left space-y-6', [
                for (final (index, venue) in edition.venues.indexed) _venue(context, venue, first: index == 0),
              ]),
            ]),
          Card([
            CardHeader(classes: 'flex flex-row items-center gap-4', [
              lucide.ShieldCheck(classes: 'h-8 w-8 text-primary'),
              CardTitle([.text(context.t('info.codeOfConductTitle'))]),
            ]),
            CardContent(classes: 'space-y-6', [
              p(classes: 'text-muted-foreground', [
                .text('${context.t('info.codeOfConductText')} '),
                a(
                  href: '/code-of-conduct',
                  classes: 'text-primary font-semibold underline hover:no-underline',
                  [.text(context.t('info.codeOfConductLink'))],
                ),
                .text('.'),
              ]),
              div(classes: 'pt-4 border-t border-border space-y-4', [
                p(classes: 'text-sm font-semibold text-foreground/90', [
                  .text(context.t('info.codeOfConductExpectation')),
                ]),
                if (principles.isNotEmpty)
                  ul(classes: 'space-y-3', [
                    for (final principle in principles)
                      li(classes: 'flex items-start gap-3', [
                        lucide.CircleCheck(classes: 'h-5 w-5 text-primary shrink-0 mt-0.5'),
                        span(classes: 'text-sm font-medium text-foreground/80', [.text('$principle')]),
                      ]),
                  ]),
              ]),
            ]),
          ]),
        ]),
        div([
          h3(classes: 'text-2xl font-headline font-bold text-center mb-8', [.text(context.t('info.faqTitle'))]),
          Accordion(classes: 'w-full max-w-3xl mx-auto', [
            for (final (index, item) in faqItems.indexed)
              AccordionItem('item-$index', [
                AccordionTrigger(classes: 'text-left font-semibold', [.text('${(item as Map)['question']}')]),
                AccordionContent(classes: 'text-muted-foreground', [.text('${item['answer']}')]),
              ]),
          ]),
        ]),
      ]),
    ]);
  }

  Component _venue(BuildContext context, Venue venue, {required bool first}) {
    return div(classes: first ? 'space-y-3' : 'pt-4 border-t border-border space-y-3', [
      p(classes: 'font-bold text-primary', [.text(context.t(venue.labelKey))]),
      div(classes: 'flex flex-col space-y-2', [
        div(classes: 'h-20 flex items-center', [
          img(src: venue.logoUrl, alt: venue.logoAlt, classes: 'w-64 h-auto object-contain'),
        ]),
        div([
          a(
            href: venue.mapsUrl,
            target: Target.blank,
            attributes: {'rel': 'noopener noreferrer'},
            classes: 'font-semibold text-foreground hover:text-primary transition-colors',
            [.text(venue.name)],
          ),
          p(classes: 'text-muted-foreground text-sm', [.text(context.t(venue.locationKey))]),
        ]),
      ]),
    ]);
  }
}
