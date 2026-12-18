import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/section_heading.dart';
import '../components/ui/accordion.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';

/// Venues, code of conduct and FAQ of an [Edition].
class Info extends StatelessComponent {
  const Info(this.edition, {super.key});

  final Edition edition;

  @override
  Component build(BuildContext context) {
    final faqItems = context.tList(edition.k('info.faq'));
    final principles = context.tList('info.codeOfConductPrinciples');

    return section(id: 'info', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        SectionHeading(
          eyebrow: context.t('info.eyebrow'),
          title: context.t('info.title'),
          href: '${pagePathOf(edition)}#info',
        ),
        div(classes: 'mt-12 grid gap-10 lg:grid-cols-12 lg:gap-12', [
          div(classes: 'space-y-6 lg:col-span-5', [
            if (edition.venues.isNotEmpty)
              _panel(
                lucide.MapPin(classes: 'h-5 w-5'),
                context.t(edition.venues.length == 1 ? 'info.venueTitleSingular' : 'info.venueTitle'),
                [
                  for (final (index, venue) in edition.venues.indexed) _venue(context, venue, first: index == 0),
                ],
              ),
            _panel(lucide.ShieldCheck(classes: 'h-5 w-5'), context.t('info.codeOfConductTitle'), [
              p(classes: 'text-muted-foreground', [
                .text('${context.t('info.codeOfConductText')} '),
                a(
                  href: '/code-of-conduct',
                  classes: 'font-semibold text-primary underline underline-offset-4 hover:no-underline',
                  [.text(context.t('info.codeOfConductLink'))],
                ),
                .text('.'),
              ]),
              div(classes: 'mt-6 space-y-4 border-t pt-6', [
                p(classes: 'text-sm font-semibold', [.text(context.t('info.codeOfConductExpectation'))]),
                if (principles.isNotEmpty)
                  ul(classes: 'space-y-3', [
                    for (final principle in principles)
                      li(classes: 'flex items-start gap-3', [
                        lucide.CircleCheck(classes: 'mt-0.5 h-5 w-5 shrink-0 text-primary'),
                        span(classes: 'text-sm text-muted-foreground', [.text('$principle')]),
                      ]),
                  ]),
              ]),
            ]),
          ]),
          div(classes: 'lg:col-span-7', [
            h3(classes: 'mb-4 font-headline text-xl font-bold', [.text(context.t('info.faqTitle'))]),
            Accordion(
              classes: 'space-y-3',
              onValueChange: (value) {
                // Values are `item-<index>` (below); only openings are logged.
                final index = int.tryParse(value?.replaceFirst('item-', '') ?? '');
                if (index == null || index >= faqItems.length) return;
                Analytics.faqOpen(edition.year, '${(faqItems[index] as Map)['question']}');
              },
              [
                for (final (index, item) in faqItems.indexed)
                  AccordionItem('item-$index', classes: 'rounded-2xl border bg-card px-5 shadow-sm md:px-6', [
                    AccordionTrigger(classes: 'py-5 text-left font-semibold hover:no-underline', [
                      .text('${(item as Map)['question']}'),
                    ]),
                    AccordionContent(classes: 'pb-5 text-base leading-relaxed text-muted-foreground', [
                      .text('${item['answer']}'),
                    ]),
                  ]),
              ],
            ),
          ]),
        ]),
      ]),
    ]);
  }

  static Component _panel(Component icon, String title, List<Component> children) {
    return div(classes: 'rounded-3xl border bg-card p-6 shadow-sm md:p-8', [
      div(classes: 'flex items-center gap-3', [
        div(classes: 'flex h-10 w-10 items-center justify-center rounded-xl bg-primary/10 text-primary', [icon]),
        h3(classes: 'font-headline text-xl font-bold', [.text(title)]),
      ]),
      div(classes: 'mt-6', children),
    ]);
  }

  Component _venue(BuildContext context, Venue venue, {required bool first}) {
    return div(classes: first ? 'space-y-3' : 'mt-6 space-y-3 border-t pt-6', [
      p(classes: 'text-sm font-semibold uppercase tracking-wider text-primary', [.text(context.t(venue.labelKey))]),
      div(classes: 'flex h-16 items-center', [
        img(src: venue.logoUrl, alt: venue.logoAlt, classes: 'h-auto max-h-16 w-56 object-contain object-left'),
      ]),
      div([
        a(
          href: venue.mapsUrl,
          target: Target.blank,
          attributes: {'rel': 'noopener noreferrer'},
          classes: 'font-semibold transition-colors hover:text-primary',
          [.text(venue.name)],
        ),
        p(classes: 'text-sm text-muted-foreground', [.text(context.t(venue.locationKey))]),
      ]),
    ]);
  }
}
