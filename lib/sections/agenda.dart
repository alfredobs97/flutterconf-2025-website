import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/badge.dart';
import '../components/ui/card.dart';
import '../components/ui/tabs.dart';
import '../data/models.dart';
import '../editions/edition.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/cn.dart';

const _triggerClasses =
    'flex-1 flex flex-col sm:flex-row items-center justify-center gap-1 sm:gap-2 text-[11px] sm:text-sm md:text-base py-3 sm:py-3 data-[state=active]:bg-background data-[state=active]:shadow-md transition-all whitespace-normal sm:whitespace-nowrap h-full min-h-[3.5rem] sm:min-h-[3rem]';

/// Agenda of an [Edition], split in morning/afternoon tracks.
class Agenda extends StatelessComponent {
  const Agenda(this.edition, {super.key});

  final Edition edition;

  /// `(09:00 - 13:30)`: start of the first session and end of the last one.
  static String _hours(List<Session> sessions) =>
      '(${sessions.first.time.split(' - ').first} - ${sessions.last.time.split(' - ').last})';

  @override
  Component build(BuildContext context) {
    final morningSessions = edition.agenda.where((e) => e.track == SessionTrack.morning).toList();
    final afternoonSessions = edition.agenda.where((e) => e.track == SessionTrack.afternoon).toList();

    return section(id: 'agenda', classes: 'container mx-auto px-4 py-20 scroll-mt-20', [
      div(classes: 'mb-16 text-center', [
        Badge(variant: BadgeVariant.outline, classes: 'mb-4 border-primary/30 text-primary', [
          .text(context.t('agenda.title')),
        ]),
        div([
          a(
            href: '${pagePathOf(edition)}#agenda',
            classes: 'group inline-flex items-center justify-center gap-2 mb-4 transition-all hover:opacity-80',
            [
              h2(classes: 'text-4xl md:text-5xl font-bold tracking-tight', [
                .text('Agenda '),
                span(classes: 'text-primary', [.text('FlutterConf ${edition.year}')]),
              ]),
              lucide.Link(
                classes: 'w-6 h-6 md:w-8 md:h-8 opacity-0 group-hover:opacity-50 transition-opacity text-foreground',
              ),
            ],
          ),
        ]),
        p(classes: 'text-muted-foreground max-w-2xl mx-auto text-lg', [
          .text(context.t(edition.k('agenda.subtitle'))),
        ]),
      ]),
      Tabs(defaultValue: 'morning', classes: 'w-full max-w-4xl mx-auto', [
        TabsList(classes: 'flex w-full mb-8 sm:mb-12 h-auto p-1 bg-muted/50 backdrop-blur-sm border border-border/50', [
          TabsTrigger('morning', classes: _triggerClasses, [
            span(classes: 'font-bold sm:font-medium', [.text(context.t(edition.k('agenda.tabs.morning')))]),
            span(classes: 'text-[10px] sm:text-sm opacity-70 sm:opacity-100', [.text(_hours(morningSessions))]),
          ]),
          TabsTrigger('afternoon', classes: _triggerClasses, [
            span(classes: 'font-bold sm:font-medium', [.text(context.t(edition.k('agenda.tabs.afternoon')))]),
            span(classes: 'text-[10px] sm:text-sm opacity-70 sm:opacity-100', [.text(_hours(afternoonSessions))]),
          ]),
        ]),
        TabsContent('morning', classes: 'space-y-6 focus-visible:ring-0', [_TrackTimeline(morningSessions)]),
        TabsContent('afternoon', classes: 'space-y-6 focus-visible:ring-0', [_TrackTimeline(afternoonSessions)]),
      ]),
    ]);
  }
}

class _TrackTimeline extends StatelessComponent {
  const _TrackTimeline(this.sessions);

  final List<Session> sessions;

  @override
  Component build(BuildContext context) {
    return div(
      classes:
          'relative space-y-6 before:absolute before:inset-0 before:ml-5 before:-translate-x-px md:before:mx-auto md:before:translate-x-0 before:h-full before:w-0.5 before:bg-gradient-to-b before:from-transparent before:via-border before:to-transparent',
      [
        for (final (index, session) in sessions.indexed)
          div(
            classes: cn([
              'relative flex items-center gap-4 md:gap-0 md:justify-normal md:odd:flex-row-reverse group animate-in fade-in slide-in-from-bottom-4 duration-500',
              index == 0 ? '' : 'mt-8',
            ]),
            styles: Styles(raw: {'animation-delay': '${index * 50}ms'}),
            [
              // Dot
              div(
                classes:
                    'flex shrink-0 items-center justify-center w-10 h-10 rounded-full border border-background bg-muted shadow md:order-1 md:group-odd:-translate-x-1/2 md:group-even:translate-x-1/2 group-hover:scale-110 group-hover:border-primary/50 transition-all duration-300 z-10',
                [
                  switch (session.type) {
                    SessionType.breakSession => lucide.Coffee(classes: 'w-5 h-5 text-muted-foreground'),
                    SessionType.event => lucide.PartyPopper(classes: 'w-5 h-5 text-accent'),
                    SessionType.session => lucide.Presentation(classes: 'w-5 h-5 text-primary'),
                  },
                ],
              ),
              // Card
              Card(
                classes: cn([
                  'flex-1 min-w-0 md:w-[calc(50%-2.5rem)] md:flex-none bg-card/50 backdrop-blur-sm border-border/50 hover:border-primary/30 transition-all duration-300 shadow-sm hover:shadow-md',
                  session.speaker != null ? 'border-l-4 border-l-primary' : '',
                ]),
                [_sessionBody(context, session)],
              ),
            ],
          ),
      ],
    );
  }

  Component _sessionBody(BuildContext context, Session session) {
    final language = session.language;
    final speaker = session.speaker;
    final role = session.role;
    final descriptionKey = session.descriptionKey;
    final imageUrl = session.imageUrl;
    return CardContent(classes: 'p-4 md:p-6', [
      div(classes: 'flex flex-wrap items-center gap-2 mb-3', [
        div(classes: 'flex items-center gap-1.5 text-primary font-bold text-sm', [
          lucide.Clock(classes: 'w-4 h-4 shrink-0'),
          span(classes: 'truncate', [.text(session.time)]),
        ]),
        if (session.type == SessionType.session)
          Badge(
            variant: BadgeVariant.secondary,
            classes: 'bg-primary/10 text-primary hover:bg-primary/20 border-none shrink-0',
            [.text(context.t('agenda.badges.sessionTalk'))],
          ),
        if (session.type == SessionType.breakSession)
          Badge(
            variant: BadgeVariant.outline,
            classes: 'text-muted-foreground font-normal shrink-0',
            [.text(context.t('agenda.badges.break'))],
          ),
        if (session.type == SessionType.event)
          Badge(
            variant: BadgeVariant.outline,
            classes: 'text-accent/80 border-accent/30 font-normal shrink-0',
            [.text(context.t('agenda.badges.event'))],
          ),
      ]),
      h3(
        classes: 'text-lg md:text-xl font-bold mb-2 group-hover:text-primary transition-colors text-wrap break-words',
        [
          .text(session.title),
          if (language != null)
            span(
              classes: 'ml-2 text-base md:text-lg opacity-80 inline-block align-baseline',
              attributes: {'title': language == 'es' ? 'Spanish' : 'English'},
              [.text(language == 'es' ? '🇪🇸' : '🇬🇧')],
            ),
        ],
      ),
      if (speaker != null)
        div(classes: 'mt-4 pt-4 border-t border-border/50', [
          div(classes: 'flex items-start gap-4', [
            div(
              classes:
                  'mt-1 h-10 w-10 md:h-12 md:w-12 shrink-0 rounded-full bg-muted flex items-center justify-center overflow-hidden border border-border/50',
              [
                if (imageUrl != null)
                  img(
                    src: imageUrl,
                    alt: speaker,
                    classes: 'w-full h-full object-cover',
                    attributes: {'referrerpolicy': 'no-referrer'},
                  )
                else
                  lucide.User(classes: 'w-5 h-5 md:w-6 md:h-6 text-muted-foreground'),
              ],
            ),
            div(classes: 'min-w-0 flex-1 pt-0.5', [
              div(classes: 'font-bold text-sm truncate', [.text(speaker)]),
              if (role != null) div(classes: 'text-xs text-muted-foreground mb-2 break-words', [.text(role)]),
              if (descriptionKey != null)
                p(classes: 'text-sm text-muted-foreground leading-relaxed mt-1 italic break-words', [
                  .text('"${context.t(descriptionKey)}"'),
                ]),
            ]),
          ]),
        ]),
    ]);
  }
}
