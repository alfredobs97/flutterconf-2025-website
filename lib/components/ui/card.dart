import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../utils/cn.dart';

class Card extends StatelessComponent {
  const Card(this.children, {this.classes, this.onClick, this.attributes, super.key});

  final List<Component> children;
  final String? classes;
  final VoidCallback? onClick;
  final Map<String, String>? attributes;

  @override
  Component build(BuildContext context) {
    return div(
      classes: cn(['rounded-lg border bg-card text-card-foreground shadow-sm', classes]),
      attributes: attributes,
      events: onClick == null ? null : {'click': (_) => onClick!()},
      children,
    );
  }
}

class CardHeader extends StatelessComponent {
  const CardHeader(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['flex flex-col space-y-1.5 p-6', classes]), children);
}

class CardTitle extends StatelessComponent {
  const CardTitle(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) =>
      div(classes: cn(['text-2xl font-semibold leading-none tracking-tight', classes]), children);
}

class CardDescription extends StatelessComponent {
  const CardDescription(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['text-sm text-muted-foreground', classes]), children);
}

class CardContent extends StatelessComponent {
  const CardContent(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['p-6 pt-0', classes]), children);
}

class CardFooter extends StatelessComponent {
  const CardFooter(this.children, {this.classes, super.key});

  final List<Component> children;
  final String? classes;

  @override
  Component build(BuildContext context) => div(classes: cn(['flex items-center p-6 pt-0', classes]), children);
}
