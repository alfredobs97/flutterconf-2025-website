import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/section_heading.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';
import '../utils/cn.dart';

/// Logo tile and image sizes of each tier. Full class literals so that Tailwind finds them.
typedef _TierStyle = ({String tileClasses, int width, int height, String h});

const _tile =
    'flex items-center justify-center rounded-2xl border bg-card shadow-sm transition duration-300 hover:-translate-y-1 hover:shadow-lg';

_TierStyle _tierStyle(SponsorTierSize size) => switch (size) {
  SponsorTierSize.platinum => (tileClasses: '$_tile h-40 w-full max-w-md p-6', width: 280, height: 95, h: '95px'),
  SponsorTierSize.gold => (tileClasses: '$_tile h-32 w-full max-w-64 p-6', width: 200, height: 80, h: '70px'),
  SponsorTierSize.collaborator => (
    tileClasses: '$_tile h-24 w-[calc(50%-0.5rem)] p-4 sm:h-28 sm:w-60 sm:p-6',
    width: 180,
    height: 70,
    h: '60px',
  ),
};

const _primaryDossier =
    'inline-flex min-h-12 items-center justify-center gap-2 rounded-full bg-white px-6 py-3 text-center text-sm font-semibold text-primary shadow-lg transition hover:bg-white/90 sm:text-base';
const _secondaryDossier =
    'inline-flex min-h-12 items-center justify-center gap-2 rounded-full border border-white/30 bg-white/10 px-6 py-3 text-center text-sm font-semibold text-white transition hover:bg-white/20 sm:text-base';

/// Sponsors of an [Edition] by tier, plus a call for sponsors with the dossiers while the edition is upcoming.
class SponsorsSection extends StatelessComponent {
  const SponsorsSection(this.edition, {super.key});

  final Edition edition;

  @override
  Component build(BuildContext context) {
    final dossiers = edition.isPast ? const <EditionLink>[] : edition.sponsorDossiers;
    final hasTiers = edition.sponsorTiers.isNotEmpty;
    final title = context.t(edition.k('sponsors.title'));
    final subtitle = context.t(edition.k('sponsors.subtitle'));

    // Only the call for sponsors: a band with less padding, it sits on the same background as "about".
    return section(id: 'sponsors', classes: hasTiers || dossiers.isEmpty ? null : 'py-8 md:py-12', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        // Without sponsors yet, the edition's title and subtitle go inside the call for sponsors.
        if (hasTiers || dossiers.isEmpty) ...[
          SectionHeading(
            eyebrow: context.t('sponsors.eyebrow'),
            title: title,
            subtitle: subtitle,
            href: '${pagePathOf(edition)}#sponsors',
            centered: true,
          ),
          if (hasTiers)
            div(classes: 'mt-14 space-y-14', [
              for (final tier in edition.sponsorTiers) _tier(context, tier),
            ]),
        ],
        if (dossiers.isNotEmpty)
          _callForSponsors(
            context,
            dossiers,
            title: hasTiers ? context.t('sponsors.callTitle') : title,
            text: hasTiers ? context.t('sponsors.callText') : subtitle,
            belowTiers: hasTiers,
          ),
      ]),
    ]);
  }

  Component _tier(BuildContext context, SponsorTier tier) {
    final style = _tierStyle(tier.size);
    return div([
      div(classes: 'mb-8 flex items-center gap-4', [
        div(classes: 'h-px flex-1 bg-border', []),
        h3(classes: 'text-xs font-semibold uppercase tracking-[0.2em] text-muted-foreground', [
          .text(context.t(tier.titleKey)),
        ]),
        div(classes: 'h-px flex-1 bg-border', []),
      ]),
      div(classes: 'flex flex-wrap justify-center gap-4', [
        for (final sponsor in tier.sponsors)
          a(
            href: sponsor.website,
            target: Target.blank,
            attributes: {'rel': 'noopener noreferrer'},
            events: trackClick(() => Analytics.sponsorClick(sponsor.name, edition.year)),
            classes: style.tileClasses,
            [
              img(
                src: sponsor.logoUrl,
                alt: sponsor.name,
                width: style.width,
                height: style.height,
                classes: 'w-auto object-contain',
                styles: Styles(raw: {'height': style.h, 'width': 'auto', 'max-width': '100%'}),
              ),
            ],
          ),
      ]),
    ]);
  }

  Component _callForSponsors(
    BuildContext context,
    List<EditionLink> dossiers, {
    required String title,
    required String text,
    required bool belowTiers,
  }) {
    const titleClasses = 'font-headline text-3xl font-bold tracking-tight sm:text-4xl md:text-5xl';
    final heading = <Component>[.text(title)];
    return div(
      classes: cn([
        'relative isolate overflow-hidden rounded-3xl bg-primary px-6 py-12 text-primary-foreground shadow-xl sm:px-10 md:px-14 md:py-16',
        if (belowTiers) 'mt-20',
      ]),
      [
        div(classes: 'absolute -right-24 -top-24 -z-10 h-80 w-80 rounded-full bg-sky-400/40 blur-3xl', []),
        div(classes: 'absolute -bottom-32 -left-16 -z-10 h-80 w-80 rounded-full bg-accent/25 blur-3xl', []),
        div(
          classes:
              'absolute inset-0 -z-10 bg-[linear-gradient(to_right,rgba(255,255,255,0.08)_1px,transparent_1px),linear-gradient(to_bottom,rgba(255,255,255,0.08)_1px,transparent_1px)] bg-[size:48px_48px] [mask-image:radial-gradient(ellipse_at_top_right,black,transparent_70%)]',
          [],
        ),
        div(classes: 'grid items-center gap-10 lg:grid-cols-[1.5fr_1fr]', [
          div([
            // Below the tiers the section heading already shows the eyebrow.
            if (belowTiers)
              h3(classes: titleClasses, heading)
            else ...[
              p(classes: 'text-sm font-semibold uppercase tracking-[0.2em] text-sky-200', [
                .text(context.t('sponsors.eyebrow')),
              ]),
              h2(classes: 'mt-3 $titleClasses', [
                a(href: '${pagePathOf(edition)}#sponsors', classes: 'transition-colors hover:text-sky-100', heading),
              ]),
            ],
            p(classes: 'mt-5 max-w-2xl whitespace-pre-line text-lg text-primary-foreground/80', [.text(text)]),
          ]),
          div(classes: 'flex flex-col gap-3 sm:flex-row lg:flex-col lg:items-end', [
            for (final (index, dossier) in dossiers.indexed) _dossier(context, dossier, primary: index == 0),
          ]),
        ]),
      ],
    );
  }

  Component _dossier(BuildContext context, EditionLink dossier, {required bool primary}) {
    final event = dossier.gtagEvent;
    return a(
      href: dossier.url,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      events: event == null
          ? null
          : trackClick(() => Analytics.sponsorDossier(event, edition.year, ClickSource.sponsors)),
      classes: primary ? _primaryDossier : _secondaryDossier,
      [
        .text(context.t(dossier.labelKey)),
        lucide.ArrowUpRight(classes: 'h-5 w-5'),
      ],
    );
  }
}
