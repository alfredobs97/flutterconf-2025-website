import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../utils/cn.dart';

enum ButtonVariant { defaultVariant, destructive, outline, secondary, ghost, link }

enum ButtonSize { defaultSize, sm, lg, icon }

const _base =
    'inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0';

String _variantClasses(ButtonVariant variant) => switch (variant) {
  ButtonVariant.defaultVariant => 'bg-primary text-primary-foreground hover:bg-primary/90',
  ButtonVariant.destructive => 'bg-destructive text-destructive-foreground hover:bg-destructive/90',
  ButtonVariant.outline => 'border border-input bg-background hover:bg-accent hover:text-accent-foreground',
  ButtonVariant.secondary => 'bg-secondary text-secondary-foreground hover:bg-secondary/80',
  ButtonVariant.ghost => 'hover:bg-accent hover:text-accent-foreground',
  ButtonVariant.link => 'text-primary underline-offset-4 hover:underline',
};

String _sizeClasses(ButtonSize size) => switch (size) {
  ButtonSize.defaultSize => 'h-10 px-4 py-2',
  ButtonSize.sm => 'h-9 rounded-md px-3',
  ButtonSize.lg => 'h-11 rounded-md px-8',
  ButtonSize.icon => 'h-10 w-10',
};

/// Equivalent of shadcn `buttonVariants(...)`. Use it on `a(classes: buttonClasses(...))`
/// for the `asChild` links.
String buttonClasses({
  ButtonVariant variant = ButtonVariant.defaultVariant,
  ButtonSize size = ButtonSize.defaultSize,
  String? className,
}) => cnMerge([_base, _variantClasses(variant), _sizeClasses(size), className]);

/// shadcn `Button` rendered as a `<button>`.
class Button extends StatelessComponent {
  const Button(
    this.children, {
    this.variant = ButtonVariant.defaultVariant,
    this.size = ButtonSize.defaultSize,
    this.classes,
    this.onClick,
    this.disabled = false,
    this.type = ButtonType.button,
    this.attributes,
    super.key,
  });

  final List<Component> children;
  final ButtonVariant variant;
  final ButtonSize size;

  /// Extra classes (shadcn `className`).
  final String? classes;
  final VoidCallback? onClick;
  final bool disabled;
  final ButtonType type;
  final Map<String, String>? attributes;

  @override
  Component build(BuildContext context) {
    return button(
      type: type,
      disabled: disabled,
      onClick: onClick,
      classes: buttonClasses(variant: variant, size: size, className: classes),
      attributes: attributes,
      children,
    );
  }
}
