import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

/// Heading of a landing section: a small uppercase [eyebrow], the [title] (linked to [href], the section's
/// own anchor) and an optional [subtitle].
class SectionHeading extends StatelessComponent {
  const SectionHeading({
    required this.eyebrow,
    required this.title,
    this.href,
    this.subtitle,
    this.centered = false,
    super.key,
  });

  final String eyebrow;
  final String title;

  /// Anchor of the section, including the page path (the site uses `<base href="/">`).
  final String? href;
  final String? subtitle;
  final bool centered;

  @override
  Component build(BuildContext context) {
    final href = this.href;
    final subtitle = this.subtitle;
    return div(classes: centered ? 'mx-auto max-w-3xl text-center' : 'max-w-3xl', [
      p(classes: 'text-sm font-semibold uppercase tracking-[0.2em] text-primary', [.text(eyebrow)]),
      h2(classes: 'mt-3 font-headline text-3xl font-bold tracking-tight text-foreground sm:text-4xl md:text-5xl', [
        if (href != null)
          a(href: href, classes: 'transition-colors hover:text-primary', [.text(title)])
        else
          .text(title),
      ]),
      if (subtitle != null)
        p(classes: 'mt-4 whitespace-pre-line text-lg text-muted-foreground md:text-xl', [.text(subtitle)]),
    ]);
  }
}
