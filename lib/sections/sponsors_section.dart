import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../components/ui/card.dart';
import '../editions/edition.dart';
import '../l10n/locale.dart';
import '../utils/browser.dart';

const _linkClasses =
    'grayscale opacity-80 hover:grayscale-0 hover:opacity-100 transition-all duration-300 transform hover:scale-105';

/// Logo and title styles of each tier. Full class literals so that Tailwind finds them.
typedef _TierStyle = ({
  String titleClasses,
  String rowClasses,
  int width,
  int height,
  String imgClasses,
  String h,
  String maxW,
});

_TierStyle _tierStyle(SponsorTierSize size) => switch (size) {
  SponsorTierSize.platinum => (
    titleClasses: 'text-2xl font-headline text-center mb-10 text-primary font-bold uppercase tracking-wider',
    rowClasses: 'flex justify-center items-center gap-14 flex-wrap',
    width: 280,
    height: 95,
    imgClasses: 'max-h-[95px] max-w-[280px] w-auto object-contain',
    h: '95px',
    maxW: '280px',
  ),
  SponsorTierSize.gold => (
    titleClasses: 'text-xl font-headline text-center mb-10 text-primary/80 font-bold uppercase tracking-wider',
    rowClasses: 'flex justify-center items-center gap-12 flex-wrap',
    width: 200,
    height: 80,
    imgClasses: 'max-h-[70px] max-w-[200px] w-auto object-contain',
    h: '70px',
    maxW: '200px',
  ),
  SponsorTierSize.collaborator => (
    titleClasses: 'text-xl font-headline text-center mb-10 text-primary/80 font-bold uppercase tracking-wider',
    rowClasses: 'flex justify-center items-center gap-12 flex-wrap',
    width: 180,
    height: 70,
    imgClasses: 'max-h-[60px] max-w-[180px] w-auto object-contain',
    h: '60px',
    maxW: '180px',
  ),
};

/// Sponsors of an [Edition] by tier, plus the sponsor dossiers while the edition is upcoming.
class SponsorsSection extends StatelessComponent {
  const SponsorsSection(this.edition, {super.key});

  final Edition edition;

  Component _logo(Sponsor sponsor, _TierStyle style) {
    return a(
      href: sponsor.website,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: _linkClasses,
      [
        img(
          src: sponsor.logoUrl,
          alt: sponsor.name,
          width: style.width,
          height: style.height,
          classes: style.imgClasses,
          styles: Styles(raw: {'height': style.h, 'width': 'auto', 'max-width': style.maxW}),
        ),
      ],
    );
  }

  Component _dossier(BuildContext context, EditionLink dossier, {required bool primary}) {
    final event = dossier.gtagEvent;
    return a(
      href: dossier.url,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      onClick: event == null ? null : () => gtagEvent(event, {'edition': edition.year}),
      classes: primary
          ? buttonClasses(
              size: ButtonSize.lg,
              className: 'font-semibold text-lg w-full sm:w-auto h-14 px-8 shadow-lg hover:shadow-primary/20',
            )
          : buttonClasses(
              size: ButtonSize.lg,
              variant: ButtonVariant.outline,
              className:
                  'font-semibold text-lg w-full sm:w-auto h-14 px-8 border-primary text-primary hover:bg-primary/5',
            ),
      [
        lucide.Download(classes: 'mr-2 h-6 w-6'),
        .text(context.t(dossier.labelKey)),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
    final dossiers = edition.isPast ? const <EditionLink>[] : edition.sponsorDossiers;
    return section(id: 'sponsors', classes: 'py-24 bg-muted/30', [
      div(classes: 'container mx-auto px-4', [
        Card(
          classes: 'max-w-5xl mx-auto border-none shadow-2xl overflow-hidden bg-gradient-to-br from-card to-background',
          [
            CardContent(classes: 'p-8 md:p-16 space-y-12', [
              div(classes: 'text-center space-y-6', [
                div(classes: 'flex justify-center mb-6', [
                  div(classes: 'p-5 bg-primary/10 rounded-full', [
                    lucide.HeartHandshake(classes: 'h-16 w-16 text-primary'),
                  ]),
                ]),
                h2(classes: 'text-4xl md:text-5xl font-headline font-bold tracking-tight text-primary', [
                  .text(context.t(edition.k('sponsors.title'))),
                ]),
                p(classes: 'text-xl md:text-2xl text-muted-foreground whitespace-pre-line max-w-3xl mx-auto', [
                  .text(context.t(edition.k('sponsors.subtitle'))),
                ]),
              ]),
              if (edition.sponsorTiers.isNotEmpty)
                div(classes: 'space-y-16 py-8', [
                  for (final tier in edition.sponsorTiers)
                    div([
                      h3(classes: _tierStyle(tier.size).titleClasses, [.text(context.t(tier.titleKey))]),
                      div(classes: _tierStyle(tier.size).rowClasses, [
                        for (final sponsor in tier.sponsors) _logo(sponsor, _tierStyle(tier.size)),
                      ]),
                    ]),
                ]),
              if (dossiers.isNotEmpty)
                div(classes: 'flex flex-col sm:flex-row justify-center items-center gap-8 pt-8', [
                  for (final (index, dossier) in dossiers.indexed) _dossier(context, dossier, primary: index == 0),
                ]),
            ]),
          ],
        ),
      ]),
    ]);
  }
}
