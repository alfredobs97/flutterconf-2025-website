import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../utils/cn.dart';

/// Uncontrolled tabs (shadcn/Radix style).
///
/// ```dart
/// Tabs(defaultValue: 'morning', [
///   TabsList([
///     TabsTrigger('morning', [.text('Morning')]),
///     TabsTrigger('afternoon', [.text('Afternoon')]),
///   ]),
///   TabsContent('morning', [...]),
///   TabsContent('afternoon', [...]),
/// ])
/// ```
/// Triggers render `data-state="active|inactive"`; inactive contents are not rendered.
class Tabs extends StatefulComponent {
  const Tabs(this.children, {required this.defaultValue, this.onValueChange, this.classes, super.key});

  final List<Component> children;
  final String defaultValue;
  final void Function(String value)? onValueChange;
  final String? classes;

  @override
  State<Tabs> createState() => _TabsState();
}

class _TabsState extends State<Tabs> {
  late String _value = component.defaultValue;

  void _select(String value) {
    if (value == _value) return;
    setState(() => _value = value);
    component.onValueChange?.call(value);
  }

  @override
  Component build(BuildContext context) {
    return _TabsScope(
      value: _value,
      select: _select,
      child: div(classes: component.classes, component.children),
    );
  }
}

class _TabsScope extends InheritedComponent {
  const _TabsScope({required this.value, required this.select, required super.child});

  final String value;
  final void Function(String) select;

  static _TabsScope of(BuildContext context) {
    final scope = context.dependOnInheritedComponentOfExactType<_TabsScope>();
    assert(scope != null, 'TabsTrigger/TabsContent must be inside Tabs');
    return scope!;
  }

  @override
  bool updateShouldNotify(_TabsScope oldComponent) => oldComponent.value != value;
}

class TabsList extends StatelessComponent {
  const TabsList(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    return div(
      classes: cn([
        'inline-flex h-10 items-center justify-center rounded-md bg-muted p-1 text-muted-foreground',
        classes,
      ]),
      attributes: {'role': 'tablist'},
      children,
    );
  }
}

class TabsTrigger extends StatelessComponent {
  const TabsTrigger(this.value, this.children, {this.classes, super.key});

  final String value;
  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final scope = _TabsScope.of(context);
    final active = scope.value == value;
    return button(
      type: ButtonType.button,
      classes: cn([
        'inline-flex items-center justify-center whitespace-nowrap rounded-sm px-3 py-1.5 text-sm font-medium ring-offset-background transition-all focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 data-[state=active]:bg-background data-[state=active]:text-foreground data-[state=active]:shadow-sm',
        classes,
      ]),
      attributes: {
        'role': 'tab',
        'aria-selected': active ? 'true' : 'false',
        'data-state': active ? 'active' : 'inactive',
      },
      onClick: () => scope.select(value),
      children,
    );
  }
}

class TabsContent extends StatelessComponent {
  const TabsContent(this.value, this.children, {this.classes, super.key});

  final String value;
  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final scope = _TabsScope.of(context);
    if (scope.value != value) return const .empty();
    return div(
      classes: cn([
        'mt-2 ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2',
        classes,
      ]),
      attributes: {'role': 'tabpanel', 'data-state': 'active'},
      children,
    );
  }
}
