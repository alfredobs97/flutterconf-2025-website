import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/section_heading.dart';
import '../l10n/locale.dart';

class About extends StatelessComponent {
  const About({this.pagePath = '/', super.key});

  /// Route of the page that contains the section, for the heading anchor (the site uses `<base href="/">`).
  final String pagePath;

  @override
  Component build(BuildContext context) {
    return section(id: 'about', [
      div(classes: 'container mx-auto grid items-center gap-14 px-4 md:px-6 lg:grid-cols-2 lg:gap-16', [
        div([
          SectionHeading(
            eyebrow: context.t('about.eyebrow'),
            title: context.t('about.title'),
            href: '$pagePath#about',
          ),
          div(classes: 'mt-6 space-y-4 text-lg leading-relaxed text-muted-foreground', [
            p([.text(context.t('about.paragraph1'))]),
            p([.text(context.t('about.paragraph2'))]),
          ]),
        ]),
        div(classes: 'relative isolate mb-6 lg:mb-0', [
          div(
            classes:
                'absolute -inset-6 -z-10 rounded-[2rem] bg-gradient-to-tr from-primary/25 via-sky-300/20 to-accent/20 blur-2xl',
            [],
          ),
          div(classes: 'relative aspect-[4/3] overflow-hidden rounded-3xl shadow-2xl ring-1 ring-black/5', [
            img(
              src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753553865/48952394171_3a1cd7872d_b_qsqqs2.jpg',
              alt: 'FlutterConf Logo',
              classes: 'h-full w-full object-cover',
            ),
          ]),
          div(classes: 'absolute -bottom-6 left-4 rounded-2xl border bg-card p-5 shadow-xl sm:left-8', [
            p(classes: 'font-headline text-2xl font-extrabold text-primary sm:text-3xl', [
              .text(context.t('about.sinceTitle')),
            ]),
            p(classes: 'text-sm font-medium text-muted-foreground', [.text(context.t('about.sinceText'))]),
          ]),
        ]),
      ]),
    ]);
  }
}
