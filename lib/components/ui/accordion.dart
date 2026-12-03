import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../../utils/cn.dart';

/// Single + collapsible accordion (shadcn `type="single" collapsible`).
///
/// ```dart
/// Accordion([
///   AccordionItem('item-0', [
///     AccordionTrigger([.text('Question')]),
///     AccordionContent([.text('Answer')]),
///   ]),
/// ])
/// ```
/// Closed contents stay in the HTML with the `hidden` attribute (SEO friendly).
class Accordion extends StatefulComponent {
  const Accordion(this.children, {this.defaultValue, this.classes, this.onValueChange, super.key});

  final List<Component> children;

  /// Value of the item open initially (none by default).
  final String? defaultValue;
  final String? classes;

  /// Called after a click with the value of the item now open, or null when it was closed.
  final void Function(String? value)? onValueChange;

  @override
  State<Accordion> createState() => _AccordionState();
}

class _AccordionState extends State<Accordion> {
  late String? _open = component.defaultValue;

  void _toggle(String value) {
    setState(() => _open = _open == value ? null : value);
    component.onValueChange?.call(_open);
  }

  @override
  Component build(BuildContext context) {
    return _AccordionScope(
      openValue: _open,
      toggle: _toggle,
      child: div(classes: component.classes, component.children),
    );
  }
}

class _AccordionScope extends InheritedComponent {
  const _AccordionScope({required this.openValue, required this.toggle, required super.child});

  final String? openValue;
  final void Function(String) toggle;

  static _AccordionScope of(BuildContext context) {
    final scope = context.dependOnInheritedComponentOfExactType<_AccordionScope>();
    assert(scope != null, 'AccordionItem must be inside Accordion');
    return scope!;
  }

  @override
  bool updateShouldNotify(_AccordionScope oldComponent) => oldComponent.openValue != openValue;
}

class _ItemScope extends InheritedComponent {
  const _ItemScope({required this.value, required super.child});

  final String value;

  static String of(BuildContext context) {
    final scope = context.dependOnInheritedComponentOfExactType<_ItemScope>();
    assert(scope != null, 'AccordionTrigger/AccordionContent must be inside AccordionItem');
    return scope!.value;
  }

  @override
  bool updateShouldNotify(_ItemScope oldComponent) => oldComponent.value != value;
}

class AccordionItem extends StatelessComponent {
  const AccordionItem(this.value, this.children, {this.classes, super.key});

  final String value;
  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final open = _AccordionScope.of(context).openValue == value;
    return _ItemScope(
      value: value,
      child: div(
        classes: cn(['border-b', classes]),
        attributes: {'data-state': open ? 'open' : 'closed'},
        children,
      ),
    );
  }
}

class AccordionTrigger extends StatelessComponent {
  const AccordionTrigger(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final scope = _AccordionScope.of(context);
    final value = _ItemScope.of(context);
    final open = scope.openValue == value;
    return div(classes: 'flex', [
      button(
        type: ButtonType.button,
        classes: cn([
          'flex flex-1 items-center justify-between py-4 font-medium transition-all hover:underline [&[data-state=open]>svg]:rotate-180',
          classes,
        ]),
        attributes: {'aria-expanded': open ? 'true' : 'false', 'data-state': open ? 'open' : 'closed'},
        onClick: () => scope.toggle(value),
        [
          ...children,
          lucide.ChevronDown(classes: 'h-4 w-4 shrink-0 transition-transform duration-200'),
        ],
      ),
    ]);
  }
}

class AccordionContent extends StatelessComponent {
  const AccordionContent(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) {
    final open = _AccordionScope.of(context).openValue == _ItemScope.of(context);
    return div(
      classes:
          'overflow-hidden text-sm transition-all data-[state=closed]:animate-accordion-up data-[state=open]:animate-accordion-down',
      attributes: {'data-state': open ? 'open' : 'closed', 'role': 'region', if (!open) 'hidden': ''},
      [
        div(classes: cn(['pb-4 pt-0', classes]), children),
      ],
    );
  }
}
