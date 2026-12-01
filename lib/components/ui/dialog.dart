import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../../utils/browser.dart';
import '../../utils/cn.dart';

/// Controlled modal dialog. Renders nothing when [open] is false.
///
/// Closes (calls `onOpenChange(false)`) on overlay click, X button and Escape.
/// Locks body scroll while open.
///
/// ```dart
/// Dialog(
///   open: selected != null,
///   onOpenChange: (open) => setState(() { if (!open) selected = null; }),
///   contentClasses: 'max-w-3xl',
///   [DialogHeader([DialogTitle([.text('Title')]), DialogDescription([.text('...')])]), ...],
/// )
/// ```
/// Place it at the section/page root, not inside ancestors with `transform`,
/// `backdrop-filter` or running `animate-in` (they would become the containing block of the
/// `fixed` overlay).
class Dialog extends StatefulComponent {
  const Dialog(
    this.children, {
    required this.open,
    required this.onOpenChange,
    this.contentClasses,
    this.closeLabel = 'Close',
    super.key,
  });

  final List<Component> children;
  final bool open;
  final void Function(bool open) onOpenChange;

  /// Extra classes for the content box (shadcn `className` of `DialogContent`), e.g. `max-w-3xl`.
  final String? contentClasses;

  /// Text of the sr-only close label.
  final String closeLabel;

  @override
  State<Dialog> createState() => _DialogState();
}

class _DialogState extends State<Dialog> {
  Unsubscribe? _unsubscribe;

  @override
  void initState() {
    super.initState();
    if (component.open) _attach();
  }

  @override
  void didUpdateComponent(Dialog oldComponent) {
    super.didUpdateComponent(oldComponent);
    if (component.open && _unsubscribe == null) {
      _attach();
    } else if (!component.open && _unsubscribe != null) {
      _detach();
    }
  }

  @override
  void dispose() {
    _detach();
    super.dispose();
  }

  void _attach() {
    setBodyScrollLock(true);
    _unsubscribe = addEscapeListener(() => component.onOpenChange(false));
  }

  void _detach() {
    if (_unsubscribe == null) return;
    _unsubscribe!();
    _unsubscribe = null;
    setBodyScrollLock(false);
  }

  @override
  Component build(BuildContext context) {
    if (!component.open) return const .empty();
    return .fragment([
      div(
        classes:
            'fixed inset-0 z-50 bg-black/80 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0',
        attributes: {'data-state': 'open'},
        events: {'click': (_) => component.onOpenChange(false)},
        const [],
      ),
      div(
        classes: cn([
          'fixed left-[50%] top-[50%] z-50 grid w-full max-w-lg translate-x-[-50%] translate-y-[-50%] gap-4 border bg-background p-6 shadow-lg duration-200 data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[state=closed]:slide-out-to-left-1/2 data-[state=closed]:slide-out-to-top-[48%] data-[state=open]:slide-in-from-left-1/2 data-[state=open]:slide-in-from-top-[48%] sm:rounded-lg',
          component.contentClasses,
        ]),
        attributes: {'role': 'dialog', 'aria-modal': 'true', 'data-state': 'open'},
        [
          ...component.children,
          button(
            type: ButtonType.button,
            classes:
                'absolute right-4 top-4 rounded-sm opacity-70 ring-offset-background transition-opacity hover:opacity-100 focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 disabled:pointer-events-none data-[state=open]:bg-accent data-[state=open]:text-muted-foreground',
            attributes: {'data-state': 'open'},
            onClick: () => component.onOpenChange(false),
            [
              lucide.X(classes: 'h-4 w-4'),
              span(classes: 'sr-only', [.text(component.closeLabel)]),
            ],
          ),
        ],
      ),
    ]);
  }
}

class DialogHeader extends StatelessComponent {
  const DialogHeader(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      div(classes: cn(['flex flex-col space-y-1.5 text-center sm:text-left', classes]), children);
}

class DialogFooter extends StatelessComponent {
  const DialogFooter(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      div(classes: cn(['flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2', classes]), children);
}

class DialogTitle extends StatelessComponent {
  const DialogTitle(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      h2(classes: cn(['text-lg font-semibold leading-none tracking-tight', classes]), children);
}

class DialogDescription extends StatelessComponent {
  const DialogDescription(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => p(classes: cn(['text-sm text-muted-foreground', classes]), children);
}
