import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../l10n/locale.dart';

class About extends StatelessComponent {
  const About({this.pagePath = '/', super.key});

  /// Route of the page that contains the section, for the heading anchor (the site uses `<base href="/">`).
  final String pagePath;

  @override
  Component build(BuildContext context) {
    return section(id: 'about', classes: 'bg-secondary/30', [
      div(classes: 'container mx-auto px-4 md:px-6', [
        div(classes: 'flex flex-col items-center text-center space-y-4 mb-12', [
          h2(classes: 'text-3xl font-headline font-bold tracking-tight sm:text-4xl', [
            a(href: '$pagePath#about', classes: 'hover:text-primary transition-colors', [
              .text(context.t('about.title')),
            ]),
          ]),
        ]),
        div(classes: 'grid md:grid-cols-2 gap-12 items-center', [
          div(classes: 'space-y-4', [
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('about.paragraph1'))]),
            p(classes: 'text-muted-foreground text-lg', [.text(context.t('about.paragraph2'))]),
          ]),
          div(classes: 'relative h-80 rounded-lg overflow-hidden shadow-xl flex items-center justify-center', [
            div(classes: 'absolute inset-0 bg-gradient-to-tr from-primary to-accent opacity-20', []),
            img(
              src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753553865/48952394171_3a1cd7872d_b_qsqqs2.jpg',
              alt: 'FlutterConf Logo',
              classes: 'absolute inset-0 h-full w-full object-cover opacity-80',
            ),
          ]),
        ]),
      ]),
    ]);
  }
}
