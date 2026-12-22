import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/ui/card.dart';
import '../l10n/locale.dart';
import '../layout/site_layout.dart';

@client
class CodeOfConductPage extends StatelessComponent {
  const CodeOfConductPage({super.key});

  @override
  Component build(BuildContext context) {
    return SiteLayout(path: '/code-of-conduct', [Builder(builder: _content)]);
  }

  /// Built below `SiteLayout`'s `LocaleProvider`: with the page's own `context`, `context.t` can't see the
  /// selected language and always falls back to Spanish.
  Component _content(BuildContext context) {
    final listItems = context.tList('codeOfConduct.unacceptableBehaviorList');

    return .fragment([
      div(classes: 'bg-background py-16 md:py-24 lg:py-32', [
        div(classes: 'container mx-auto px-4 md:px-6', [
          Card(classes: 'max-w-4xl mx-auto', [
            CardHeader([
              h1(classes: 'text-3xl font-headline font-bold text-center leading-none tracking-tight sm:text-4xl', [
                .text(context.t('codeOfConduct.title')),
              ]),
            ]),
            CardContent(classes: 'prose prose-lg max-w-none text-muted-foreground', [
              section(classes: 'py-2', [
                _heading(context.t('codeOfConduct.missionTitle')),
                p([.text(context.t('codeOfConduct.missionText'))]),
              ]),
              section(classes: 'py-2', [
                _heading(context.t('codeOfConduct.expectedBehaviorTitle')),
                p([.text(context.t('codeOfConduct.expectedBehaviorText'))]),
                ul([
                  _labelled(context.t('codeOfConduct.expectedBehaviorList.respect')),
                  _labelled(context.t('codeOfConduct.expectedBehaviorList.inclusive')),
                  _labelled(context.t('codeOfConduct.expectedBehaviorList.professional')),
                  _labelled(context.t('codeOfConduct.expectedBehaviorList.collaborate')),
                ]),
              ]),
              section(classes: 'py-2', [
                _heading(context.t('codeOfConduct.unacceptableBehaviorTitle')),
                p([.text(context.t('codeOfConduct.unacceptableBehaviorText'))]),
                ul([
                  for (final item in listItems) li([.text('$item')]),
                ]),
                p([.text(context.t('codeOfConduct.unacceptableBehaviorFooter'))]),
              ]),
              section(classes: 'py-2', [
                _heading(context.t('codeOfConduct.reportingTitle')),
                p([.text(context.t('codeOfConduct.reportingText1'))]),
                p([.text(context.t('codeOfConduct.reportingText2'))]),
                ul([
                  _labelled(context.t('codeOfConduct.reportingList.inPerson')),
                  _labelled(context.t('codeOfConduct.reportingList.email')),
                ]),
                p([.text(context.t('codeOfConduct.reportingText3'))]),
              ]),
              section(classes: 'py-2', [
                _heading(context.t('codeOfConduct.consequencesTitle')),
                p([.text(context.t('codeOfConduct.consequencesText1'))]),
                p([.text(context.t('codeOfConduct.consequencesText2'))]),
                p([.text(context.t('codeOfConduct.consequencesText3'))]),
              ]),
            ]),
          ]),
        ]),
      ]),
    ]);
  }

  static Component _heading(String text) =>
      h2(classes: 'text-2xl font-headline font-bold text-foreground', [.text(text)]);

  /// Mirrors `<li><strong>{s.split(':')[0]}:</strong> {s.split(':')[1]}</li>`.
  static Component _labelled(String value) {
    final parts = value.split(':');
    return li([
      strong([.text('${parts[0]}:')]),
      .text(' ${parts.length > 1 ? parts[1] : ''}'),
    ]);
  }
}
