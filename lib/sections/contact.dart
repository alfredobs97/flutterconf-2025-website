import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/icons/social_icons.dart';
import '../components/ui/button.dart';
import '../components/ui/card.dart';
import '../components/ui/toast.dart';
import '../l10n/locale.dart';
import '../utils/browser.dart';

const _email = 'flutterconf@gmail.com';

class Contact extends StatefulComponent {
  const Contact({this.pagePath = '/', super.key});

  /// Route of the page that contains the section, for the heading anchor (the site uses `<base href="/">`).
  final String pagePath;

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  bool _copied = false;
  bool _toastError = false;
  String? _toastTitle;
  String? _toastDescription;
  int _toastId = 0;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  Future<void> _copy(BuildContext context) async {
    final ok = await copyToClipboard(_email);
    if (!mounted) return;
    // ignore: use_build_context_synchronously
    final title = context.t(ok ? 'contact.copied' : 'contact.copyError');
    // ignore: use_build_context_synchronously
    final description = context.t(ok ? 'contact.copiedDescription' : 'contact.copyErrorDescription');
    setState(() {
      _toastId++;
      _toastError = !ok;
      _toastTitle = title;
      _toastDescription = description;
      if (ok) _copied = true;
    });
    if (ok) {
      _resetTimer?.cancel();
      _resetTimer = Timer(const Duration(seconds: 2), () {
        if (mounted) setState(() => _copied = false);
      });
    }
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'contact', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            a(href: '${component.pagePath}#contact', classes: 'hover:text-primary transition-colors', [
              .text(context.t('contact.title')),
            ]),
          ]),
          p(classes: 'max-w-2xl text-muted-foreground text-lg', [.text(context.t('contact.subtitle'))]),
        ]),
        div(classes: 'flex justify-center', [
          Card(classes: 'p-2 w-full max-w-md', [
            CardContent(classes: 'p-6 text-center', [
              p(classes: 'text-muted-foreground mb-4', [.text(context.t('contact.emailPrompt'))]),
              div(classes: 'flex items-center justify-center gap-2', [
                span(classes: 'text-xl font-bold text-primary break-all', [.text(_email)]),
                Button(
                  variant: ButtonVariant.ghost,
                  size: ButtonSize.icon,
                  onClick: () => _copy(context),
                  classes: 'shrink-0',
                  [
                    if (_copied) lucide.Check(classes: 'h-5 w-5 text-green-500') else lucide.Copy(classes: 'h-5 w-5'),
                    span(classes: 'sr-only', [.text(context.t('contact.copyEmail'))]),
                  ],
                ),
              ]),
              a(
                href: 'mailto:$_email',
                classes: buttonClasses(className: 'mt-6 w-full max-w-xs mx-auto'),
                [
                  lucide.Mail(classes: 'mr-2 h-4 w-4'),
                  .text(context.t('contact.sendEmail')),
                ],
              ),
              div(classes: 'mt-6 border-t pt-6', [
                p(classes: 'text-muted-foreground mb-4', [.text(context.t('contact.followUs'))]),
                div(classes: 'flex justify-center items-center gap-4', [
                  a(
                    href: 'https://x.com/flutterconfes',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Twitter de FlutterConf ES'},
                    classes: 'text-muted-foreground hover:text-primary transition-colors',
                    [const Twitter(classes: 'h-6 w-6')],
                  ),
                  a(
                    href: 'https://www.linkedin.com/company/flutterconf-es',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'LinkedIn de FlutterConf ES'},
                    classes: 'text-muted-foreground hover:text-primary transition-colors',
                    [const Linkedin(classes: 'h-6 w-6')],
                  ),
                  a(
                    href: 'https://www.instagram.com/flutterconfdev/',
                    target: Target.blank,
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Instagram de FlutterConf ES'},
                    classes: 'text-muted-foreground hover:text-primary transition-colors',
                    [const Instagram(classes: 'h-6 w-6')],
                  ),
                ]),
              ]),
            ]),
          ]),
        ]),
      ]),
      if (_toastTitle != null)
        Toast(
          key: ValueKey(_toastId),
          title: _toastTitle,
          description: _toastDescription,
          variant: _toastError ? ToastVariant.destructive : ToastVariant.defaultVariant,
          onDismiss: () => setState(() => _toastTitle = null),
        ),
    ]);
  }
}
