import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../../utils/browser.dart';
import '../../utils/cn.dart';

enum SheetSide { top, bottom, left, right }

String _sideClasses(SheetSide side) => switch (side) {
  SheetSide.top => 'inset-x-0 top-0 border-b data-[state=closed]:slide-out-to-top data-[state=open]:slide-in-from-top',
  SheetSide.bottom =>
    'inset-x-0 bottom-0 border-t data-[state=closed]:slide-out-to-bottom data-[state=open]:slide-in-from-bottom',
  SheetSide.left =>
    'inset-y-0 left-0 h-full w-3/4 border-r data-[state=closed]:slide-out-to-left data-[state=open]:slide-in-from-left sm:max-w-sm',
  SheetSide.right =>
    'inset-y-0 right-0 h-full w-3/4  border-l data-[state=closed]:slide-out-to-right data-[state=open]:slide-in-from-right sm:max-w-sm',
};

/// Controlled side sheet (e.g. mobile menu). Renders nothing when [open] is false.
/// Overlay click, X button and Escape call `onOpenChange(false)`.
///
/// Place it as a SIBLING of a `sticky`/`backdrop-blur` header, never inside it.
class Sheet extends StatefulComponent {
  const Sheet(
    this.children, {
    required this.open,
    required this.onOpenChange,
    this.side = SheetSide.right,
    this.classes,
    this.closeLabel = 'Close',
    super.key,
  });

  final List<Component> children;
  final bool open;
  final void Function(bool open) onOpenChange;
  final SheetSide side;
  final String? classes;
  final String closeLabel;

  @override
  State<Sheet> createState() => _SheetState();
}

class _SheetState extends State<Sheet> {
  Unsubscribe? _unsubscribe;

  @override
  void initState() {
    super.initState();
    if (component.open) _attach();
  }

  @override
  void didUpdateComponent(Sheet oldComponent) {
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
            'fixed inset-0 z-50 bg-black/80  data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0',
        attributes: {'data-state': 'open'},
        events: {'click': (_) => component.onOpenChange(false)},
        const [],
      ),
      div(
        classes: cn([
          'fixed z-50 gap-4 bg-background p-6 shadow-lg transition ease-in-out data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:duration-300 data-[state=open]:duration-500',
          _sideClasses(component.side),
          component.classes,
        ]),
        attributes: {'role': 'dialog', 'aria-modal': 'true', 'data-state': 'open'},
        [
          ...component.children,
          button(
            type: ButtonType.button,
            classes:
                'absolute right-4 top-4 rounded-sm opacity-70 ring-offset-background transition-opacity hover:opacity-100 focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 disabled:pointer-events-none data-[state=open]:bg-secondary',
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

class SheetHeader extends StatelessComponent {
  const SheetHeader(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      div(classes: cn(['flex flex-col space-y-2 text-center sm:text-left', classes]), children);
}

class SheetFooter extends StatelessComponent {
  const SheetFooter(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      div(classes: cn(['flex flex-col-reverse sm:flex-row sm:justify-end sm:space-x-2', classes]), children);
}

class SheetTitle extends StatelessComponent {
  const SheetTitle(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      h2(classes: cn(['text-lg font-semibold text-foreground', classes]), children);
}

class SheetDescription extends StatelessComponent {
  const SheetDescription(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => p(classes: cn(['text-sm text-muted-foreground', classes]), children);
}
