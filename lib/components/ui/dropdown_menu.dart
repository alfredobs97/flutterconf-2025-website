import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../utils/browser.dart';
import '../../utils/cn.dart';

/// Simple dropdown menu (shadcn style). Closes on outside click, Escape and item click.
///
/// ```dart
/// DropdownMenu([
///   DropdownMenuTrigger(classes: buttonClasses(variant: .ghost, size: .sm), [.text('ES')]),
///   DropdownMenuContent(align: DropdownAlign.end, [
///     DropdownMenuItem(onClick: () => ..., [.text('Español')]),
///   ]),
/// ])
/// ```
class DropdownMenu extends StatefulComponent {
  const DropdownMenu(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  State<DropdownMenu> createState() => _DropdownMenuState();
}

class _DropdownMenuState extends State<DropdownMenu> {
  bool _open = false;
  Unsubscribe? _clickSub;
  Unsubscribe? _keySub;

  @override
  void initState() {
    super.initState();
    _clickSub = addDocumentClickListener((event) {
      if (_open && !eventTargetWithin(event, '[data-dropdown-root]')) _setOpen(false);
    });
    _keySub = addEscapeListener(() {
      if (_open) _setOpen(false);
    });
  }

  @override
  void dispose() {
    _clickSub?.call();
    _keySub?.call();
    super.dispose();
  }

  void _setOpen(bool value) => setState(() => _open = value);

  @override
  Component build(BuildContext context) {
    return _DropdownScope(
      open: _open,
      setOpen: _setOpen,
      child: div(
        classes: cn(['relative inline-block', component.classes]),
        attributes: {'data-dropdown-root': '', 'data-state': _open ? 'open' : 'closed'},
        component.children,
      ),
    );
  }
}

class _DropdownScope extends InheritedComponent {
  const _DropdownScope({required this.open, required this.setOpen, required super.child});

  final bool open;
  final void Function(bool) setOpen;

  static _DropdownScope of(BuildContext context) {
    final scope = context.dependOnInheritedComponentOfExactType<_DropdownScope>();
    assert(scope != null, 'Dropdown parts must be inside DropdownMenu');
    return scope!;
  }

  @override
  bool updateShouldNotify(_DropdownScope oldComponent) => oldComponent.open != open;
}

/// `<button>` that toggles the menu. Pass `classes: buttonClasses(...)` for button styling.
class DropdownMenuTrigger extends StatelessComponent {
  const DropdownMenuTrigger(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final scope = _DropdownScope.of(context);
    return button(
      type: ButtonType.button,
      classes: classes,
      attributes: {
        'aria-haspopup': 'menu',
        'aria-expanded': scope.open ? 'true' : 'false',
        'data-state': scope.open ? 'open' : 'closed',
      },
      onClick: () => scope.setOpen(!scope.open),
      children,
    );
  }
}

enum DropdownAlign { start, end }

class DropdownMenuContent extends StatelessComponent {
  const DropdownMenuContent(this.children, {this.align = DropdownAlign.start, this.classes, super.key});

  final List<Component> children;
  final DropdownAlign align;
  final String? classes;

  @override
  Component build(BuildContext context) {
    if (!_DropdownScope.of(context).open) return const .empty();
    return div(
      classes: cn([
        'absolute top-full mt-1',
        align == DropdownAlign.end ? 'right-0' : 'left-0',
        'z-50 min-w-[8rem] overflow-hidden rounded-md border bg-popover p-1 text-popover-foreground shadow-md data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2',
        classes,
      ]),
      attributes: {'role': 'menu', 'data-state': 'open', 'data-side': 'bottom'},
      children,
    );
  }
}

class DropdownMenuItem extends StatelessComponent {
  const DropdownMenuItem(this.children, {this.onClick, this.classes, super.key});

  final List<Component> children;
  final VoidCallback? onClick;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final scope = _DropdownScope.of(context);
    return div(
      classes: cn([
        'relative flex cursor-default select-none items-center gap-2 rounded-sm px-2 py-1.5 text-sm outline-none transition-colors hover:bg-accent hover:text-accent-foreground focus:bg-accent focus:text-accent-foreground data-[disabled]:pointer-events-none data-[disabled]:opacity-50 [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0',
        classes,
      ]),
      attributes: {'role': 'menuitem', 'tabindex': '0'},
      events: {
        'click': (_) {
          onClick?.call();
          scope.setOpen(false);
        },
      },
      children,
    );
  }
}

class DropdownMenuSeparator extends StatelessComponent {
  const DropdownMenuSeparator({this.classes, super.key});

  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['-mx-1 my-1 h-px bg-muted', classes]), const []);
}

class DropdownMenuLabel extends StatelessComponent {
  const DropdownMenuLabel(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['px-2 py-1.5 text-sm font-semibold', classes]), children);
}
