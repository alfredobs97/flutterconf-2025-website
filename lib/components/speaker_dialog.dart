import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/icons/social_icons.dart';
import '../components/ui/dialog.dart';
import '../data/models.dart';

/// Speaker detail dialog shared by the speakers and agenda (2025) sections.
/// Renders nothing while [speaker] is null.
///
/// Place it at the section root (not inside transformed ancestors).
class SpeakerDialog extends StatelessComponent {
  const SpeakerDialog({required this.speaker, required this.onClose, super.key});

  final Speaker? speaker;
  final void Function() onClose;

  @override
  Component build(BuildContext context) {
    final s = speaker;
    return Dialog(
      open: s != null,
      onOpenChange: (open) {
        if (!open) onClose();
      },
      contentClasses: 'sm:max-w-[625px]',
      s == null
          ? const []
          : [
              DialogHeader(classes: 'flex flex-col sm:flex-row gap-6', [
                img(
                  src: s.avatarUrl,
                  alt: s.name,
                  width: 150,
                  height: 150,
                  classes: 'rounded-lg aspect-square object-cover object-center',
                ),
                div(classes: 'space-y-2 text-left', [
                  // DialogTitle classes merged by hand (text-lg -> text-2xl).
                  h2(classes: 'font-semibold leading-none tracking-tight text-2xl font-headline', [.text(s.name)]),
                  DialogDescription([.text('${s.title} at ${s.company}')]),
                  div(classes: 'flex gap-2', [
                    if (s.socials.twitter != null)
                      a(
                        href: s.socials.twitter!,
                        target: Target.blank,
                        attributes: {'rel': 'noopener noreferrer'},
                        [
                          const Twitter(classes: 'h-5 w-5 text-muted-foreground hover:text-primary'),
                        ],
                      ),
                    if (s.socials.linkedin != null)
                      a(
                        href: s.socials.linkedin!,
                        target: Target.blank,
                        attributes: {'rel': 'noopener noreferrer'},
                        [
                          const Linkedin(classes: 'h-5 w-5 text-muted-foreground hover:text-primary'),
                        ],
                      ),
                  ]),
                ]),
              ]),
              div(classes: 'py-4 space-y-4', [
                p(classes: 'text-sm text-foreground', [.text(s.bio)]),
                div(classes: 'p-4 bg-secondary/50 rounded-lg', [
                  h4(classes: 'font-bold font-headline mb-2', [.text('Talk: ${s.talkTitle}')]),
                  p(classes: 'text-sm text-muted-foreground', [.text(s.talkAbstract)]),
                ]),
              ]),
            ],
    );
  }
}
