import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../components/ui/card.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/browser.dart';

typedef _Sponsor = ({String name, String logoUrl, String website});

const List<_Sponsor> _sponsors = [
  (
    name: 'Flutter',
    logoUrl: 'https://storage.googleapis.com/cms-storage-bucket/lockup_flutter_horizontal.847ae81f5430402216fd.svg',
    website: 'https://flutter.dev',
  ),
];

const List<_Sponsor> _collaborators = [
  (
    name: 'Netscrapers',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470884/logo_netscrapers_ekzcmj.svg',
    website: 'https://netscrapers.com/',
  ),
  (
    name: 'Xtorm',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758470968/4-XTORM-logoFC-free-standing-grey_upqyow.png',
    website: 'https://www.xtorm.eu/',
  ),
  (
    name: 'Shorebird',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758471011/logo_wordmark_c89fo5.png',
    website: 'https://shorebird.dev/',
  ),
  (
    name: 'Labhouse',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1758880674/Copia_de_LABHOUSE_Logo_01-removebg-preview_v2en1s.png',
    website: 'https://labhouse.io/',
  ),
  (
    name: 'Serverpod',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759394985/logo-horizontal_gtbby0.png',
    website: 'https://serverpod.dev',
  ),
];

const List<_Sponsor> _communities = [
  (
    name: 'GDG Marbella',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759570285/z_ztQtzy_400x400-removebg-preview_lqhtqz.png',
    website: 'https://gdg.community.dev/gdg-marbella/',
  ),
  (
    name: 'GDG Spain',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759769544/spain-vertical-transp_1_1_nyqdpy.png',
    website: 'https://gdg.community.dev/gdg-spain/',
  ),
  (
    name: 'Flutter Lleida',
    logoUrl: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759567771/logoflutterlleida_1_ht3nuf.png',
    website: 'https://www.meetup.com/flutter-lleida/',
  ),
  (
    name: 'Flutter Málaga',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759572425/d8011cdc-ecb6-4861-aefa-3cb71bc53e1f_Tn4VHgw-removebg-preview_qwprzr.png',
    website: 'https://www.meetup.com/flutter-malaga/',
  ),
  (
    name: 'Flutter Vienna',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759570279/photo_5981224993633192602_y-removebg-preview_1_zu9b84.png',
    website: 'https://www.meetup.com/flutter-vienna/',
  ),
  (
    name: 'Flutter Valencia',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759769030/Screenshot_2025-10-06_at_6.43.11_PM-removebg-preview_u1btnb.png',
    website: 'https://www.meetup.com/flutter-valencia/',
  ),
  (
    name: 'Flutter & Friends',
    logoUrl:
        'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759769383/Untitled_design-removebg-preview_ll1djf.png',
    website: 'https://www.flutterfriends.dev/',
  ),
];

class Sponsors2025 extends StatelessComponent {
  const Sponsors2025({super.key});

  Component _logo(_Sponsor sponsor, int width, int height) {
    return a(
      key: ValueKey(sponsor.name),
      href: sponsor.website,
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer'},
      classes: 'grayscale opacity-80 hover:grayscale-0 hover:opacity-100 transition-all duration-300',
      [
        img(
          src: sponsor.logoUrl,
          alt: sponsor.name,
          width: width,
          height: height,
          classes: 'h-auto w-auto max-w-full object-contain',
        ),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'sponsors', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            .text(context.t('sponsors2025.title')),
          ]),
          p(classes: 'max-w-2xl text-muted-foreground text-lg', [.text(context.t('sponsors2025.subtitle'))]),
        ]),
        div(classes: 'space-y-12', [
          div([
            h3(classes: 'text-2xl font-headline text-center mb-8 text-primary font-bold', [
              .text(context.t('sponsors2025.sponsorsTitle')),
            ]),
            div(classes: 'flex justify-center items-center gap-12 flex-wrap', [
              for (final s in _sponsors) _logo(s, 220, 75),
            ]),
          ]),
          div([
            h3(classes: 'text-2xl font-headline text-center mb-8 text-primary font-bold', [
              .text(context.t('sponsors2025.collaboratorsTitle')),
            ]),
            div(classes: 'flex justify-center items-center gap-8 flex-wrap', [
              if (_collaborators.isNotEmpty)
                for (final s in _collaborators) _logo(s, 180, 90)
              else
                Card(classes: 'w-full max-w-2xl', [
                  div(classes: 'p-6 text-center', [
                    p(classes: 'text-muted-foreground', [.text(context.t('sponsors2025.becomeCollaborator'))]),
                  ]),
                ]),
            ]),
          ]),
          div([
            h3(classes: 'text-2xl font-headline text-center mb-8 text-primary font-bold', [
              .text(context.t('sponsors2025.communitiesTitle')),
            ]),
            div(classes: 'flex justify-center items-center gap-8 flex-wrap', [
              for (final s in _communities) _logo(s, 120, 60),
            ]),
          ]),
        ]),
        div(classes: 'text-center mt-16 p-8 bg-secondary/30 rounded-lg', [
          h3(classes: 'text-2xl font-headline font-bold mb-4', [.text(context.t('sponsors2025.wantToBeSponsor'))]),
          p(classes: 'text-muted-foreground mb-6', [.text(context.t('sponsors2025.sponsorDescription'))]),
          // The 2025 dossiers are gone: point to the current edition's ones.
          div(classes: 'flex flex-col sm:flex-row justify-center items-center gap-4', [
            for (final dossier in currentEdition.sponsorDossiers)
              a(
                href: dossier.url,
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                // `events`, not `onClick`: Jaspr's `onClick` on an <a> calls preventDefault and the link would not open.
                events: switch (dossier.gtagEvent) {
                  final event? => {
                    'click': (_) => gtagEvent(event, {'edition': currentEdition.year}),
                  },
                  null => null,
                },
                classes: buttonClasses(size: .lg),
                [
                  lucide.Download(classes: 'mr-2 h-5 w-5'),
                  .text(context.t(dossier.labelKey)),
                ],
              ),
          ]),
        ]),
      ]),
    ]);
  }
}
