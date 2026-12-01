import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../components/ui/card.dart';
import '../l10n/locale.dart';
import '../utils/browser.dart';

typedef _Sponsor = ({String name, String logoUrl, String website});

const List<_Sponsor> _platinumSponsors2026 = [
  (
    name: 'Flutter',
    logoUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1280px-Google-flutter-logo.svg.png',
    website: 'https://flutter.dev',
  ),
];

const List<_Sponsor> _goldSponsors2026 = [
  (
    name: 'Google',
    logoUrl:
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/2f/Google_2015_logo.svg/1280px-Google_2015_logo.svg.png',
    website: 'https://google.com',
  ),
  (
    name: 'Widgetbook',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1775806768/Logo_with_text_for_bright_background_ymudi3.png',
    website: 'https://widgetbook.io',
  ),
  (
    name: 'Shorebird',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758471011/logo_wordmark_c89fo5.png',
    website: 'https://shorebird.dev',
  ),
];

const List<_Sponsor> _collaborators2026 = [
  (
    name: 'Netscrapers',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470884/logo_netscrapers_ekzcmj.svg',
    website: 'https://netscrapers.com/',
  ),
  (
    name: 'Serverpod',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759394985/logo-horizontal_gtbby0.png',
    website: 'https://serverpod.dev',
  ),
  (
    name: 'Xtorm',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470968/4-XTORM-logoFC-free-standing-grey_upqyow.png',
    website: 'https://www.xtorm.eu/',
  ),
];

const _linkClasses =
    'grayscale opacity-80 hover:grayscale-0 hover:opacity-100 transition-all duration-300 transform hover:scale-105';

class SponsorsSection extends StatelessComponent {
  const SponsorsSection({super.key});

  Component _logo(
    _Sponsor sponsor, {
    required int width,
    required int height,
    required String classes,
    required String h,
    required String maxW,
  }) {
    return a(
      href: sponsor.website,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: _linkClasses,
      [
        img(
          src: sponsor.logoUrl,
          alt: sponsor.name,
          width: width,
          height: height,
          classes: classes,
          styles: Styles(raw: {'height': h, 'width': 'auto', 'max-width': maxW}),
        ),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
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
                  .text(context.t('sponsors2026.title')),
                ]),
                p(classes: 'text-xl md:text-2xl text-muted-foreground whitespace-pre-line max-w-3xl mx-auto', [
                  .text(context.t('sponsors2026.subtitle')),
                ]),
              ]),
              div(classes: 'space-y-16 py-8', [
                div([
                  h3(
                    classes: 'text-2xl font-headline text-center mb-10 text-primary font-bold uppercase tracking-wider',
                    [.text(context.t('sponsors2026.platinumSponsors'))],
                  ),
                  div(classes: 'flex justify-center items-center gap-14 flex-wrap', [
                    for (final s in _platinumSponsors2026)
                      _logo(
                        s,
                        width: 280,
                        height: 95,
                        classes: 'max-h-[95px] max-w-[280px] w-auto object-contain',
                        h: '95px',
                        maxW: '280px',
                      ),
                  ]),
                ]),
                div([
                  h3(
                    classes:
                        'text-xl font-headline text-center mb-10 text-primary/80 font-bold uppercase tracking-wider',
                    [.text(context.t('sponsors2026.goldSponsors'))],
                  ),
                  div(classes: 'flex justify-center items-center gap-12 flex-wrap', [
                    for (final s in _goldSponsors2026)
                      _logo(
                        s,
                        width: 200,
                        height: 80,
                        classes: 'max-h-[70px] max-w-[200px] w-auto object-contain',
                        h: '70px',
                        maxW: '200px',
                      ),
                  ]),
                ]),
                div([
                  h3(
                    classes:
                        'text-xl font-headline text-center mb-10 text-primary/80 font-bold uppercase tracking-wider',
                    [.text(context.t('sponsors2026.collaboratorsTitle'))],
                  ),
                  div(classes: 'flex justify-center items-center gap-12 flex-wrap', [
                    for (final s in _collaborators2026)
                      _logo(
                        s,
                        width: 180,
                        height: 70,
                        classes: 'max-h-[60px] max-w-[180px] w-auto object-contain',
                        h: '60px',
                        maxW: '180px',
                      ),
                  ]),
                ]),
              ]),
              div(classes: 'flex flex-col sm:flex-row justify-center items-center gap-8 pt-8', [
                a(
                  href: 'https://drive.google.com/file/d/1XToDq8s3hYl4wzJ3e2b5c1a9g7f_8dD/view?usp=drive_link',
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  onClick: () => gtagEvent('c4_sponsors_dossier_es'),
                  classes: buttonClasses(
                    size: ButtonSize.lg,
                    className: 'font-semibold text-lg w-full sm:w-auto h-14 px-8 shadow-lg hover:shadow-primary/20',
                  ),
                  [
                    lucide.Download(classes: 'mr-2 h-6 w-6'),
                    .text(context.t('sponsors.viewDossier')),
                  ],
                ),
                a(
                  href: 'https://drive.google.com/file/d/177UYS80iwz1US4nRCBe51uGmE_hN4fbs/view?usp=drive_link',
                  target: Target.blank,
                  attributes: {'rel': 'noopener noreferrer'},
                  onClick: () => gtagEvent('c4_sponsors_dossier_en'),
                  classes: buttonClasses(
                    size: ButtonSize.lg,
                    variant: ButtonVariant.outline,
                    className:
                        'font-semibold text-lg w-full sm:w-auto h-14 px-8 border-primary text-primary hover:bg-primary/5',
                  ),
                  [
                    lucide.Download(classes: 'mr-2 h-6 w-6'),
                    .text(context.t('sponsors.viewDossierEn')),
                  ],
                ),
              ]),
            ]),
          ],
        ),
      ]),
    ]);
  }
}
