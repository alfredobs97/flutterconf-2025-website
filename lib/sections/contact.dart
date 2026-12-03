import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/icons/social_icons.dart';
import '../components/section_heading.dart';
import '../components/ui/button.dart';
import '../components/ui/toast.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';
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
    Analytics.contactEmail('copy');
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
        div(
          classes:
              'relative isolate grid gap-10 overflow-hidden rounded-3xl border bg-card p-6 shadow-sm sm:p-8 md:p-12 lg:grid-cols-2 lg:items-center lg:p-16',
          [
            div(classes: 'absolute -right-24 -top-24 -z-10 h-72 w-72 rounded-full bg-primary/10 blur-3xl', []),
            SectionHeading(
              eyebrow: context.t('contact.eyebrow'),
              title: context.t('contact.title'),
              subtitle: context.t('contact.subtitle'),
              href: '${component.pagePath}#contact',
            ),
            div(classes: 'rounded-2xl border bg-secondary/50 p-5 sm:p-6 md:p-8', [
              p(classes: 'text-sm text-muted-foreground', [.text(context.t('contact.emailPrompt'))]),
              div(classes: 'mt-2 flex items-center gap-2', [
                span(classes: 'break-all font-headline text-lg font-bold text-primary sm:text-2xl', [.text(_email)]),
                Button(
                  variant: ButtonVariant.ghost,
                  size: ButtonSize.icon,
                  onClick: () => _copy(context),
                  classes: 'shrink-0 rounded-full hover:bg-primary/10 hover:text-primary',
                  [
                    if (_copied) lucide.Check(classes: 'h-5 w-5 text-green-600') else lucide.Copy(classes: 'h-5 w-5'),
                    span(classes: 'sr-only', [.text(context.t('contact.copyEmail'))]),
                  ],
                ),
              ]),
              a(
                href: 'mailto:$_email',
                events: trackClick(() => Analytics.contactEmail('mailto')),
                classes:
                    'mt-6 inline-flex h-11 items-center justify-center gap-2 rounded-full bg-primary px-6 text-sm font-semibold text-primary-foreground shadow-sm transition hover:bg-primary/90',
                [
                  lucide.Mail(classes: 'h-4 w-4'),
                  .text(context.t('contact.sendEmail')),
                ],
              ),
              div(classes: 'mt-6 flex flex-wrap items-center gap-3 border-t pt-6', [
                p(classes: 'mr-1 text-sm text-muted-foreground', [.text(context.t('contact.followUs'))]),
                div(classes: 'flex items-center gap-2', [
                  _social(
                    'x',
                    'https://x.com/flutterconfes',
                    'Twitter de FlutterConf ES',
                    const Twitter(classes: 'h-4 w-4'),
                  ),
                  _social(
                    'linkedin',
                    'https://www.linkedin.com/company/flutterconf-es',
                    'LinkedIn de FlutterConf ES',
                    const Linkedin(classes: 'h-4 w-4'),
                  ),
                  _social(
                    'instagram',
                    'https://www.instagram.com/flutterconfdev/',
                    'Instagram de FlutterConf ES',
                    const Instagram(classes: 'h-4 w-4'),
                  ),
                ]),
              ]),
            ]),
          ],
        ),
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

  static Component _social(String network, String href, String label, Component icon) {
    return a(
      href: href,
      events: trackClick(() => Analytics.socialClick(network, ClickSource.contact)),
      target: Target.blank,
      attributes: {'rel': 'noopener noreferrer', 'aria-label': label},
      classes:
          'inline-flex h-9 w-9 items-center justify-center rounded-full border bg-background text-muted-foreground transition hover:border-primary/40 hover:text-primary',
      [icon],
    );
  }
}
