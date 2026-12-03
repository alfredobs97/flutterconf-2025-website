import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/section_heading.dart';
import '../editions/edition.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';

const _primaryButton =
    'inline-flex h-11 items-center justify-center gap-2 rounded-full bg-primary px-6 text-sm font-semibold text-primary-foreground shadow-sm transition hover:bg-primary/90';
const _outlineButton =
    'inline-flex h-11 items-center justify-center gap-2 rounded-full border bg-background px-6 text-sm font-semibold transition hover:border-primary/40 hover:text-primary';
const _textLink =
    'inline-flex items-center gap-2 text-sm font-semibold text-primary underline-offset-4 hover:underline';

/// Featured block of the latest past [edition] (shown on the home page) plus the 2019 origin story.
class PastEvent extends StatelessComponent {
  const PastEvent(this.edition, {super.key});

  final Edition edition;

  static Component _externalLink(
    String href,
    String classes,
    List<Component> children, {
    required void Function() track,
  }) {
    return a(
      href: href,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: classes,
      events: trackClick(track),
      children,
    );
  }

  @override
  Component build(BuildContext context) {
    final talksUrl = edition.talksUrl;
    return section(id: 'past-event', classes: 'bg-secondary/70', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        SectionHeading(
          eyebrow: context.t('pastEvent.eyebrow'),
          title: '${context.t('site.name')} ${edition.year}',
          subtitle: context.t(edition.k('recap.subtitle')),
          href: '/#past-event',
        ),
        // Latest past edition - Featured
        div(classes: 'mt-12 grid overflow-hidden rounded-3xl border bg-card shadow-sm lg:grid-cols-2', [
          div(classes: 'relative min-h-72 sm:min-h-96', [
            img(
              src: edition.coverImage ?? edition.heroImage,
              alt: edition.title,
              classes: 'absolute inset-0 h-full w-full object-cover',
            ),
          ]),
          div(classes: 'flex flex-col justify-center gap-6 p-8 md:p-12', [
            h3(classes: 'font-headline text-2xl font-bold tracking-tight md:text-3xl', [
              .text(context.t(edition.k('recap.title'))),
            ]),
            p(classes: 'text-lg leading-relaxed text-muted-foreground', [
              .text(context.t(edition.k('recap.description'))),
            ]),
            div(classes: 'flex flex-wrap gap-3', [
              if (talksUrl != null)
                _externalLink(
                  talksUrl,
                  _primaryButton,
                  track: () => Analytics.watchTalks(edition.year, ClickSource.pastEvent),
                  [
                    lucide.Play(classes: 'h-4 w-4'),
                    .text(context.t('pastEvent.watchTalks')),
                  ],
                ),
              a(
                href: edition.path,
                classes: _outlineButton,
                events: trackClick(() => Analytics.viewEdition(edition.year, ClickSource.pastEvent)),
                [
                  .text(context.t('pastEvent.viewEdition').replaceAll('{year}', '${edition.year}')),
                  lucide.ArrowRight(classes: 'h-4 w-4'),
                ],
              ),
            ]),
            if (edition.albums.isNotEmpty)
              div(classes: 'flex flex-col gap-3 border-t pt-6 sm:flex-row sm:flex-wrap sm:gap-x-8', [
                for (final album in edition.albums)
                  _externalLink(
                    album.url,
                    _textLink,
                    track: () => Analytics.viewAlbum(edition.year, album.labelKey, ClickSource.pastEvent),
                    [
                      lucide.Camera(classes: 'h-4 w-4'),
                      .text(context.t(album.labelKey)),
                      lucide.ArrowUpRight(classes: 'h-3.5 w-3.5'),
                    ],
                  ),
              ]),
          ]),
        ]),
        // 2019 Edition - Origin Story
        div(classes: 'mt-16 grid items-center gap-8 md:grid-cols-5 md:gap-12', [
          div(classes: 'relative aspect-[4/3] overflow-hidden rounded-3xl shadow-lg md:col-span-2', [
            img(
              src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753554068/48952580842_785e732a06_c_mcnurg.jpg',
              alt: 'FlutterConf España 2019',
              classes: 'h-full w-full object-cover',
            ),
          ]),
          div(classes: 'space-y-4 md:col-span-3', [
            span(
              classes:
                  'inline-flex rounded-full bg-primary/10 px-3 py-1 text-xs font-semibold uppercase tracking-[0.2em] text-primary',
              [.text('2019')],
            ),
            h3(classes: 'font-headline text-2xl font-bold tracking-tight sm:text-3xl', [
              .text(context.t('pastEvent.title2019')),
            ]),
            p(classes: 'text-lg leading-relaxed text-muted-foreground', [
              .text(context.t('pastEvent.description2019Part1')),
            ]),
            p(classes: 'text-lg leading-relaxed text-muted-foreground', [
              .text(context.t('pastEvent.description2019Part2')),
            ]),
            a(href: '/about-us', classes: _textLink, [
              .text(context.t('pastEvent.learnMore')),
              lucide.ArrowRight(classes: 'h-4 w-4'),
            ]),
          ]),
        ]),
      ]),
    ]);
  }
}
