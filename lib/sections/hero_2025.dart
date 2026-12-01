import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/icons/social_icons.dart';
import '../l10n/locale.dart';

class Hero2025 extends StatelessComponent {
  const Hero2025({super.key});

  @override
  Component build(BuildContext context) {
    return section(
      id: 'home',
      classes:
          'relative w-full h-[80vh] min-h-[600px] flex items-center justify-center text-center text-white overflow-hidden',
      [
        div(classes: 'absolute inset-0 bg-primary/80 z-10', const []),
        img(
          src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753553216/48946377431_c3d0469ef1_b_1_pnqi7u.jpg',
          alt: 'Speakers on stage at FlutterConf',
          classes: 'absolute inset-0 h-full w-full object-cover',
        ),
        div(classes: 'relative z-20 container mx-auto px-4 md:px-6', [
          div(classes: 'flex flex-col items-center space-y-6', [
            h1(classes: 'text-4xl font-headline font-black tracking-tighter sm:text-5xl md:text-6xl lg:text-7xl', [
              .text(context.t('hero2025.title')),
            ]),
            p(classes: 'max-w-[700px] text-lg md:text-xl text-primary-foreground/90', [
              .text(context.t('hero2025.subtitle')),
            ]),
            div(classes: 'flex flex-col sm:flex-row items-center gap-4 text-lg font-medium', [
              div(classes: 'flex items-center gap-2', [
                lucide.Calendar(classes: 'h-5 w-5'),
                span([.text(context.t('hero2025.date'))]),
              ]),
              div(classes: 'hidden sm:block', [.text('|')]),
              div(classes: 'flex items-center gap-2', [
                lucide.MapPin(classes: 'h-5 w-5'),
                span([.text(context.t('hero2025.location'))]),
              ]),
            ]),
            div(classes: 'flex flex-col items-center gap-6', [
              a(
                href: 'https://youtube.com/playlist?list=PL9STRpNoMOOucYE4Ry96ydpJ8BplQxRX8&si=zTWPB9c-80iFKBgv',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                // Button size=lg + className, merged by hand (no tailwind-merge).
                classes:
                    'inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md ring-offset-background focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 [&_svg]:pointer-events-none [&_svg]:size-4 [&_svg]:shrink-0 h-11 bg-accent hover:bg-accent/90 text-accent-foreground font-bold text-lg py-7 px-10 shadow-lg transition-transform transform hover:scale-105',
                [.text(context.t('hero2025.reliveButton'))],
              ),
              div(classes: 'flex items-center gap-2', [
                p(classes: 'text-sm font-semibold text-primary-foreground', [.text(context.t('hero2025.findUs'))]),
                div(classes: 'flex items-center gap-4', [
                  a(
                    href: 'https://x.com/flutterconfes',
                    target: Target.blank,

                    classes: 'hover:text-accent transition-colors',
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Twitter de FlutterConf ES'},
                    [const Twitter(classes: 'h-6 w-6')],
                  ),
                  a(
                    href: 'https://www.linkedin.com/company/flutterconf-es',
                    target: Target.blank,

                    classes: 'hover:text-accent transition-colors',
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'LinkedIn de FlutterConf ES'},
                    [const Linkedin(classes: 'h-6 w-6')],
                  ),
                  a(
                    href: 'https://www.instagram.com/flutterconfdev/',
                    target: Target.blank,

                    classes: 'hover:text-accent transition-colors',
                    attributes: {'rel': 'noopener noreferrer', 'aria-label': 'Instagram de FlutterConf ES'},
                    [const Instagram(classes: 'h-6 w-6')],
                  ),
                ]),
              ]),
            ]),
          ]),
        ]),
      ],
    );
  }
}
