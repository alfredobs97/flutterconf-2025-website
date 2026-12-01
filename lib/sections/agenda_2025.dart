import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/speaker_dialog.dart';
import '../components/ui/button.dart';
import '../components/ui/tabs.dart';
import '../data/data.dart';
import '../data/models.dart';
import '../l10n/locale.dart';
import '../utils/cn.dart';

String _calculateEndTime(String startTime, int duration) {
  final parts = startTime.split(':').map(int.parse).toList();
  final total = (parts[0] * 60 + parts[1] + duration) % (24 * 60);
  final h = (total ~/ 60).toString().padLeft(2, '0');
  final m = (total % 60).toString().padLeft(2, '0');
  return '$h:$m';
}

Component _eventIcon(AgendaEventType type) => switch (type) {
  AgendaEventType.talk => lucide.Mic(classes: 'h-5 w-5 text-accent'),
  AgendaEventType.workshop => lucide.Code(classes: 'h-5 w-5 text-accent'),
  AgendaEventType.panel => lucide.User(classes: 'h-5 w-5 text-accent'),
  AgendaEventType.breakEvent => lucide.Coffee(classes: 'h-5 w-5 text-accent'),
};

class Agenda2025 extends StatefulComponent {
  const Agenda2025({super.key});

  @override
  State<Agenda2025> createState() => _Agenda2025State();
}

class _Agenda2025State extends State<Agenda2025> {
  Speaker? _selected;

  Component _agendaView(BuildContext context, List<AgendaEvent> schedule) {
    return div(classes: 'divide-y divide-border rounded-lg border bg-card text-left', [
      if (schedule.isNotEmpty)
        for (final (index, event) in schedule.indexed) _row(index, event)
      else
        div(classes: 'p-12 text-center text-muted-foreground', [
          lucide.LoaderCircle(classes: 'mx-auto h-12 w-12 text-primary animate-spin mb-4'),
          h3(classes: 'text-xl font-headline font-bold text-foreground', [
            .text(context.t('agenda2025.preparingAgenda')),
          ]),
          p([.text(context.t('agenda2025.agendaSoon'))]),
        ]),
    ]);
  }

  Component _row(int index, AgendaEvent event) {
    final endTime = _calculateEndTime(event.time, event.duration);
    Speaker? speaker;
    for (final s in speakers) {
      if (s.name == event.speaker) {
        speaker = s;
        break;
      }
    }
    final found = speaker;

    return div(
      key: ValueKey(index),
      classes: cn([
        'p-4 flex flex-col sm:flex-row gap-4 justify-between items-start',
        if (event.type == AgendaEventType.breakEvent) 'bg-secondary/30',
        if (found != null) 'cursor-pointer hover:bg-secondary/20',
      ]),
      events: found == null ? null : {'click': (_) => setState(() => _selected = found)},
      [
        div(classes: 'flex gap-4 items-start sm:items-center w-full', [
          div(classes: 'text-center flex-shrink-0 w-20', [
            p(classes: 'text-sm font-bold text-primary whitespace-nowrap', [.text(event.time)]),
            p(classes: 'text-xs text-muted-foreground', [.text(endTime)]),
          ]),
          div(classes: 'pl-4 border-l-2 border-accent flex-grow', [
            h3(classes: 'font-bold text-lg font-headline', [.text(event.title)]),
            if (event.speaker != null) p(classes: 'text-muted-foreground text-sm', [.text(event.speaker!)]),
          ]),
        ]),
        div(classes: 'flex items-center gap-4 text-sm text-muted-foreground ml-auto pl-1 sm:pl-0', [
          span(classes: 'w-16 text-right', [.text('${event.duration} min')]),
          _eventIcon(event.type),
        ]),
      ],
    );
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'agenda', classes: 'bg-secondary/30', [
      div(classes: 'container mx-auto px-4', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            .text(context.t('agenda2025.title')),
          ]),
          p(classes: 'max-w-2xl text-muted-foreground text-lg', [.text(context.t('agenda2025.subtitle'))]),
        ]),
        Tabs(defaultValue: 'day1', classes: 'w-full', [
          // TabsList classes merged by hand (inline-flex -> grid).
          div(
            classes:
                'h-10 items-center justify-center rounded-md bg-muted p-1 text-muted-foreground grid w-full grid-cols-2 mb-8',
            attributes: {'role': 'tablist'},
            [
              TabsTrigger('day1', [.text(context.t('agenda2025.day1'))]),
              TabsTrigger('day2', [.text(context.t('agenda2025.day2'))]),
            ],
          ),
          TabsContent('day1', [
            _agendaView(context, day1Schedule),
            div(classes: 'mt-12 text-center', [
              h3(classes: 'text-2xl font-headline font-bold text-center mb-4', [
                .text(context.t('agenda2025.communityAfternoon')),
              ]),
              p(classes: 'text-center text-muted-foreground mb-8 max-w-2xl mx-auto', [
                .text(context.t('agenda2025.communityAfternoonDesc')),
              ]),
              a(
                href: '/community',
                classes: buttonClasses(variant: .outline, className: 'mb-8'),
                [
                  .text('${context.t('agenda2025.meetCommunity')} '),
                  lucide.ArrowRight(classes: 'ml-2 h-4 w-4'),
                ],
              ),
              _agendaView(context, day1AfternoonSchedule),
            ]),
          ]),
          TabsContent('day2', [
            div(classes: 'text-center mb-8 p-6 bg-card rounded-lg border', [
              h3(classes: 'text-2xl font-headline font-bold text-center mb-2', [
                .text(context.t('agenda2025.communityDay')),
              ]),
              p(classes: 'text-muted-foreground mb-4', [.text(context.t('agenda2025.communityDayDesc'))]),
              a(
                href: 'https://gdg.community.dev/e/mjc8ks/',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                classes: buttonClasses(),
                [.text(context.t('agenda2025.registerDay2'))],
              ),
            ]),
            _agendaView(context, day2Schedule),
          ]),
        ]),
      ]),
      SpeakerDialog(speaker: _selected, onClose: () => setState(() => _selected = null)),
    ]);
  }
}
