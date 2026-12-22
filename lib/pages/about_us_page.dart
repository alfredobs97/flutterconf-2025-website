import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/card.dart';
import '../components/ui/button.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../layout/site_layout.dart';
import '../utils/analytics.dart';

@client
class AboutUsPage extends StatelessComponent {
  const AboutUsPage({super.key});

  @override
  Component build(BuildContext context) {
    return SiteLayout(path: '/about-us', [Builder(builder: _content)]);
  }

  /// Built below `SiteLayout`'s `LocaleProvider`: with the page's own `context`, `context.t` can't see the
  /// selected language and always falls back to Spanish.
  Component _content(BuildContext context) {
    final edition2026 = editionByYear(2026);
    return .fragment([
      div(classes: 'bg-background py-16 md:py-24 lg:py-32', [
        div(classes: 'container mx-auto px-4 md:px-6', [
          Card(classes: 'max-w-4xl mx-auto', [
            CardHeader([
              h1(classes: 'text-3xl font-headline font-bold text-center leading-none tracking-tight sm:text-4xl', [
                .text(context.t('aboutUs.pageTitle')),
              ]),
            ]),
            CardContent(classes: 'prose prose-lg max-w-none text-muted-foreground', [
              section(classes: 'py-8', [
                _coverImage(
                  'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753698587/48952397566_63ebd371e5_c_fz4j04.jpg',
                  'Foto del evento de 2019',
                ),
                h2(classes: 'text-2xl font-headline font-bold text-foreground mb-6', [
                  .text(context.t('aboutUs.section2019Title')),
                ]),
                _para(context.t('aboutUs.section2019Para1')),
                _para(context.t('aboutUs.section2019Para2')),
                _para(context.t('aboutUs.section2019Para3')),
                _para(context.t('aboutUs.section2019Para4')),
                div(classes: 'text-center mt-6', [
                  a(
                    href: 'https://www.flickr.com/photos/145521657@N07/albums/72157711462488992',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer'},
                    classes: buttonClasses(size: .lg),
                    [lucide.Camera(classes: 'mr-2 h-5 w-5'), .text(context.t('aboutUs.photoAlbum2019'))],
                  ),
                ]),
              ]),
              section(classes: 'py-8', [
                h2(classes: 'text-2xl font-headline font-bold text-foreground mb-6', [
                  .text(context.t('aboutUs.section2020Title')),
                ]),
                _para(context.t('aboutUs.section2020Para')),
                div(classes: 'grid grid-cols-1 md:grid-cols-2 gap-4 my-6', [
                  _videoLink('https://www.youtube.com/watch?v=cXhTGQppycU', 'Flutter in the Dark I'),
                  _videoLink('https://www.youtube.com/watch?v=o5hxLf_jHZI', 'Lightning Flutter'),
                  _videoLink('https://www.youtube.com/watch?v=Ify7Ex3C9Oo', 'Flutter Fighters'),
                  _videoLink('https://www.youtube.com/watch?v=X_42SUN0Lnw', 'Flutter in the Dark II'),
                ]),
              ]),
              section(classes: 'py-8', [
                h2(classes: 'text-2xl font-headline font-bold text-foreground mb-6', [
                  .text(context.t('aboutUs.section2023Title')),
                ]),
                _para(context.t('aboutUs.section2023Para')),
                div(classes: 'text-center mt-6', [
                  a(
                    href: 'https://photos.app.goo.gl/8wvF3Rp1rumynV956',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer'},
                    classes: buttonClasses(size: .lg),
                    [lucide.Camera(classes: 'mr-2 h-5 w-5'), .text(context.t('aboutUs.photoAlbum2023'))],
                  ),
                ]),
              ]),
              section(classes: 'py-8', [
                h2(classes: 'text-2xl font-headline font-bold text-foreground mb-6', [
                  .text(context.t('aboutUs.section2025Title')),
                ]),
                _coverImage(
                  'https://res.cloudinary.com/dxifmrvbs/image/upload/v1764427830/54874840808_afebda20fe_b_dfvwho.jpg',
                  'Foto del evento de 2025',
                ),
                _para(context.t('aboutUs.section2025Para1')),
                p(classes: 'mb-4', []),
                _para(context.t('aboutUs.section2025Para2')),
                p(classes: 'mb-4', []),
                _para(context.t('aboutUs.section2025Para3')),
                _editionLinks(context, editionByYear(2025)),
              ]),
              section(classes: 'py-8', [
                h2(classes: 'text-2xl font-headline font-bold text-foreground mb-6', [
                  .text(context.t('aboutUs.section2026Title')),
                ]),
                _coverImage(edition2026.coverImage ?? edition2026.heroImage, 'Foto del evento de 2026'),
                _para(context.t('aboutUs.section2026Para1')),
                _para(context.t('aboutUs.section2026Para2')),
                _editionLinks(context, edition2026),
              ]),
              section(classes: 'py-6 grid md:grid-cols-2 gap-8', [
                div(classes: 'bg-secondary/30 p-6 rounded-lg', [
                  h3(classes: 'text-xl font-headline font-bold text-foreground flex items-center gap-2 mb-4', [
                    lucide.Users(),
                    .text(context.t('aboutUs.communityTitle')),
                  ]),
                  p(classes: 'mb-4', [.text(context.t('aboutUs.communityText'))]),
                ]),
                div(classes: 'bg-secondary/30 p-6 rounded-lg', [
                  h3(classes: 'text-xl font-headline font-bold text-foreground flex items-center gap-2 mb-4', [
                    lucide.Globe(),
                    .text(context.t('aboutUs.recognitionTitle')),
                  ]),
                  p(classes: 'mb-4', [.text(context.t('aboutUs.recognitionText'))]),
                ]),
              ]),
              section(classes: 'py-6', [
                div(classes: 'bg-secondary/30 p-6 rounded-lg', [
                  h3(classes: 'text-xl font-headline font-bold text-foreground flex items-center gap-2 mb-4', [
                    lucide.Handshake(),
                    .text(context.t('aboutUs.supportTitle')),
                  ]),
                  p(classes: 'mb-4', [.text(context.t('aboutUs.supportText'))]),
                  p(classes: 'font-semibold text-muted-foreground', [.text(context.t('aboutUs.supportCompanies'))]),
                ]),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  static Component _para(String text) => p(classes: 'mb-4', [.text(text)]);

  /// Buttons to the edition page, its recorded talks and its photo albums.
  static Component _editionLinks(BuildContext context, Edition edition) {
    final talksUrl = edition.talksUrl;
    final outline = buttonClasses(size: .lg, variant: .outline);
    return div(classes: 'text-center mt-6 flex flex-col sm:flex-row flex-wrap justify-center gap-4', [
      a(
        href: edition.path,
        classes: buttonClasses(size: .lg),
        events: trackClick(() => Analytics.viewEdition(edition.year, ClickSource.aboutUs)),
        [.text(context.t('pastEvent.viewEdition').replaceAll('{year}', '${edition.year}'))],
      ),
      if (talksUrl != null)
        _externalLink(talksUrl, outline, track: () => Analytics.watchTalks(edition.year, ClickSource.aboutUs), [
          lucide.Video(classes: 'mr-2 h-5 w-5'),
          .text(context.t('pastEvent.watchTalks')),
        ]),
      for (final album in edition.albums)
        _externalLink(
          album.url,
          outline,
          track: () => Analytics.viewAlbum(edition.year, album.labelKey, ClickSource.aboutUs),
          [
            lucide.Camera(classes: 'mr-2 h-5 w-5'),
            .text(context.t(album.labelKey)),
          ],
        ),
    ]);
  }

  static Component _externalLink(
    String href,
    String classes,
    List<Component> children, {
    void Function()? track,
  }) {
    return a(
      href: href,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      events: track == null ? null : trackClick(track),
      classes: classes,
      children,
    );
  }

  static Component _coverImage(String src, String alt) {
    return div(classes: 'relative h-96 rounded-lg overflow-hidden shadow-xl mb-8', [
      img(src: src, alt: alt, classes: 'absolute inset-0 h-full w-full object-cover'),
    ]);
  }

  static Component _videoLink(String href, String label) {
    return a(
      href: href,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: 'bg-secondary/30 p-4 rounded-lg flex items-center gap-3 hover:bg-secondary transition-colors',
      [
        lucide.Video(classes: 'h-6 w-6 text-primary shrink-0'),
        span(classes: 'font-semibold text-foreground', [.text(label)]),
      ],
    );
  }
}
