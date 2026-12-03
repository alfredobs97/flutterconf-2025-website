import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/icons/social_icons.dart';
import '../components/ui/button.dart';
import '../editions/registry.dart';
import '../l10n/locale.dart';
import '../utils/analytics.dart';
import 'header.dart' show editionLabel;

class Footer extends StatelessComponent {
  const Footer({super.key});

  @override
  Component build(BuildContext context) {
    final ghostIcon = buttonClasses(variant: ButtonVariant.ghost, size: ButtonSize.icon);
    return footer(classes: 'bg-secondary/50 border-t', [
      div(classes: 'container mx-auto grid grid-cols-1 gap-8 px-4 py-12 md:grid-cols-3 md:px-6', [
        div(classes: 'flex flex-col gap-4', [
          a(href: '#', classes: 'flex items-center gap-2 font-bold text-lg', [
            img(
              src: 'https://res.cloudinary.com/dxifmrvbs/image/upload/v1753553212/tliFrVJi_400x400_v0nnvh.jpg',
              alt: context.t('footer.logoAlt'),
              width: 32,
              height: 32,
              classes: 'h-8 w-8 rounded-full',
            ),
            span(classes: 'font-headline', [.text(context.t('site.name'))]),
          ]),
          p(classes: 'text-sm text-muted-foreground', [.text(context.t('footer.organizedBy'))]),
        ]),
        div(classes: 'grid grid-cols-2 gap-4 text-sm md:grid-cols-4 md:col-span-2', [
          div(classes: 'grid content-start gap-2', [
            h4(classes: 'font-semibold font-headline', [.text(context.t('footer.navigation'))]),
            a(href: '#about', classes: 'hover:text-primary', [.text(context.t('footer.about'))]),
            if (currentEdition.agenda.isNotEmpty)
              a(href: '#agenda', classes: 'hover:text-primary', [.text(context.t('footer.agenda'))]),
            a(href: '#sponsors', classes: 'hover:text-primary', [.text(context.t('footer.sponsors'))]),
          ]),
          div(classes: 'grid content-start gap-2', [
            h4(classes: 'font-semibold font-headline', [.text(context.t('footer.resources'))]),
            a(href: '#info', classes: 'hover:text-primary', [.text(context.t('footer.info'))]),
            a(href: '/code-of-conduct', classes: 'hover:text-primary', [.text(context.t('footer.codeOfConduct'))]),
            a(href: '#contact', classes: 'hover:text-primary', [.text(context.t('footer.contact'))]),
          ]),
          div(classes: 'grid content-start gap-2', [
            h4(classes: 'font-semibold font-headline', [.text(context.t('footer.editions'))]),
            for (final edition in pastEditions)
              a(
                href: edition.path,
                classes: 'hover:text-primary',
                events: trackClick(() => Analytics.viewEdition(edition.year, ClickSource.footer)),
                [.text(editionLabel(context, edition.year))],
              ),
            a(href: '/about-us', classes: 'hover:text-primary', [.text(context.t('header.ourHistory'))]),
          ]),
          div(classes: 'grid content-start gap-2', [
            h4(classes: 'font-semibold font-headline', [.text(context.t('footer.connect'))]),
            div(classes: 'flex gap-2', [
              a(
                href: 'https://x.com/flutterconfes',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                events: trackClick(() => Analytics.socialClick('x', ClickSource.footer)),
                classes: ghostIcon,
                [const Twitter(classes: 'h-5 w-5')],
              ),
              a(
                href: 'https://www.linkedin.com/company/flutterconf-es',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                events: trackClick(() => Analytics.socialClick('linkedin', ClickSource.footer)),
                classes: ghostIcon,
                [const Linkedin(classes: 'h-5 w-5')],
              ),
              a(
                href: 'https://www.instagram.com/flutterconfdev/',
                target: Target.blank,
                attributes: {'rel': 'noopener noreferrer'},
                events: trackClick(() => Analytics.socialClick('instagram', ClickSource.footer)),
                classes: ghostIcon,
                [const Instagram(classes: 'h-5 w-5')],
              ),
            ]),
          ]),
        ]),
      ]),
      div(classes: 'border-t py-4', [
        p(classes: 'text-center text-xs text-muted-foreground', [
          .text(context.t('footer.copyright').replaceAll('{year}', '${DateTime.now().year}')),
        ]),
      ]),
    ]);
  }
}
