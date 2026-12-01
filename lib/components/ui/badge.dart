import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../utils/cn.dart';

enum BadgeVariant { defaultVariant, secondary, destructive, outline }

const _base =
    'inline-flex items-center rounded-full border px-2.5 py-0.5 text-xs font-semibold transition-colors focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2';

String badgeClasses({BadgeVariant variant = BadgeVariant.defaultVariant, String? className}) => cn([
  _base,
  switch (variant) {
    BadgeVariant.defaultVariant => 'border-transparent bg-primary text-primary-foreground hover:bg-primary/80',
    BadgeVariant.secondary => 'border-transparent bg-secondary text-secondary-foreground hover:bg-secondary/80',
    BadgeVariant.destructive => 'border-transparent bg-destructive text-destructive-foreground hover:bg-destructive/80',
    BadgeVariant.outline => 'text-foreground',
  },
  className,
]);

class Badge extends StatelessComponent {
  const Badge(this.children, {this.variant = BadgeVariant.defaultVariant, this.classes, super.key});

  final List<Component> children;
  final BadgeVariant variant;
  final String? classes;

  @override
  Component build(BuildContext context) => div(
    classes: badgeClasses(variant: variant, className: classes),
    children,
  );
}
