import 'dart:async';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../../utils/cn.dart';

enum ToastVariant { defaultVariant, destructive }

/// A single toast with its own fixed viewport (bottom-right on desktop). Auto-dismisses
/// after [duration] by calling [onDismiss]; the X button calls it too.
///
/// Show it conditionally from a parent state, with a fresh key per message:
/// ```dart
/// if (_toast != null)
///   Toast(
///     key: ValueKey(_toast!.id),
///     title: 'Copied',
///     description: 'Email copied to clipboard',
///     variant: ToastVariant.defaultVariant,
///     onDismiss: () => setState(() => _toast = null),
///   ),
/// ```
/// Place it at section/page root, not inside transformed ancestors (it is `fixed`).
class Toast extends StatefulComponent {
  const Toast({
    this.title,
    this.description,
    this.variant = ToastVariant.defaultVariant,
    this.duration = const Duration(seconds: 3),
    required this.onDismiss,
    super.key,
  });

  final String? title;
  final String? description;
  final ToastVariant variant;
  final Duration duration;
  final VoidCallback onDismiss;

  @override
  State<Toast> createState() => _ToastState();
}

class _ToastState extends State<Toast> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _timer = Timer(component.duration, () => component.onDismiss());
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Component build(BuildContext context) {
    final destructive = component.variant == ToastVariant.destructive;
    return div(
      classes:
          'fixed top-0 z-[100] flex max-h-screen w-full flex-col-reverse p-4 sm:bottom-0 sm:right-0 sm:top-auto sm:flex-col md:max-w-[420px] pointer-events-none',
      [
        div(
          classes: cn([
            'group pointer-events-auto relative flex w-full items-center justify-between space-x-4 overflow-hidden rounded-md border p-6 pr-8 shadow-lg transition-all data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-80 data-[state=closed]:slide-out-to-right-full data-[state=open]:slide-in-from-top-full data-[state=open]:sm:slide-in-from-bottom-full',
            destructive
                ? 'destructive group border-destructive bg-destructive text-destructive-foreground'
                : 'border bg-background text-foreground',
          ]),
          attributes: {'role': 'status', 'data-state': 'open'},
          [
            div(classes: 'grid gap-1', [
              if (component.title != null) div(classes: 'text-sm font-semibold', [.text(component.title!)]),
              if (component.description != null) div(classes: 'text-sm opacity-90', [.text(component.description!)]),
            ]),
            button(
              type: ButtonType.button,
              classes:
                  'absolute right-2 top-2 rounded-md p-1 text-foreground/50 opacity-0 transition-opacity hover:text-foreground focus:opacity-100 focus:outline-none focus:ring-2 group-hover:opacity-100 group-[.destructive]:text-red-300 group-[.destructive]:hover:text-red-50 group-[.destructive]:focus:ring-red-400 group-[.destructive]:focus:ring-offset-red-600',
              onClick: component.onDismiss,
              [lucide.X(classes: 'h-4 w-4')],
            ),
          ],
        ),
      ],
    );
  }
}
