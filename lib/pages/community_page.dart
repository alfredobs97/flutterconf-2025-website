import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/card.dart';
import '../data/data.dart';
import '../l10n/locale.dart';
import '../layout/site_layout.dart';

@client
class CommunityPage extends StatelessComponent {
  const CommunityPage({super.key});

  @override
  Component build(BuildContext context) {
    return SiteLayout(path: '/community', [Builder(builder: _content)]);
  }

  /// Built below `SiteLayout`'s `LocaleProvider`: with the page's own `context`, `context.t` can't see the
  /// selected language and always falls back to Spanish.
  Component _content(BuildContext context) {
    return .fragment([
      div(classes: 'bg-background', [
        div(classes: 'container mx-auto px-4 md:px-6', [
          div(classes: 'max-w-5xl mx-auto', [
            section(classes: 'text-center ', [
              h1(classes: 'text-4xl font-headline font-black tracking-tighter sm:text-5xl md:text-6xl mb-8', [
                .text(context.t('community.title')),
              ]),
              div(classes: 'relative h-96 rounded-lg overflow-hidden shadow-xl mb-8', [
                img(
                  src:
                      'https://res.cloudinary.com/dxifmrvbs/image/upload/v1759565379/48945818273_ec88bbb5a0_c_odrdti.jpg',
                  alt: 'Comunidad FlutterConf',
                  classes: 'absolute inset-0 h-full w-full object-cover',
                ),
              ]),
              Card(classes: 'text-left bg-card', [
                // CardContent's base `pt-0` would override `p-6` (no tailwind-merge), so a plain div is used.
                div(classes: 'p-6', [
                  p(classes: 'text-lg text-muted-foreground', [.text(context.t('community.description1'))]),
                  p(classes: 'text-lg text-muted-foreground mt-4', [.text(context.t('community.description2'))]),
                ]),
              ]),
            ]),
            section(classes: 'mb-2 pt-1', [
              h2(classes: 'text-3xl font-headline font-bold text-center tracking-tight sm:text-4xl mb-8', [
                .text(context.t('community.representativesTitle')),
              ]),
              div(classes: 'grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-6', [
                for (final speaker in communitySpeakers)
                  div(
                    key: ValueKey(speaker.name),
                    classes: 'overflow-hidden group flex flex-col bg-card rounded-lg border',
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
                      div(classes: 'flex flex-col items-start p-4 bg-secondary/30 flex-grow', [
                        h3(classes: 'font-bold font-headline text-lg', [.text(speaker.name)]),
                        p(classes: 'text-sm text-primary flex-grow', [.text(speaker.title)]),
                      ]),
                    ],
                  ),
              ]),
            ]),
            section(classes: 'mb-2 pt-1', [
              h2(classes: 'text-3xl font-headline font-bold text-center tracking-tight sm:text-4xl mb-8', [
                .text(context.t('community.agendaTitle')),
              ]),
              div(classes: 'grid md:grid-cols-1 gap-6', [
                _agendaCard(
                  lucide.Users(classes: 'h-12 w-12 text-primary shrink-0'),
                  context.t('community.roundtableTitle'),
                  context.t('community.roundtableDesc'),
                ),
                _agendaCard(
                  lucide.MessageSquare(classes: 'h-12 w-12 text-primary shrink-0'),
                  context.t('community.podcastTitle'),
                  context.t('community.podcastDesc'),
                ),
                _agendaCard(
                  lucide.Beer(classes: 'h-12 w-12 text-primary shrink-0'),
                  context.t('community.networkingTitle'),
                  context.t('community.networkingDesc'),
                ),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  static Component _agendaCard(Component icon, String title, String desc) {
    return Card(classes: 'flex flex-col md:flex-row items-center gap-6 p-6', [
      icon,
      div([
        h3(classes: 'text-2xl font-headline font-bold text-foreground mb-2', [.text(title)]),
        p(classes: 'text-muted-foreground', [.text(desc)]),
      ]),
    ]);
  }
}
