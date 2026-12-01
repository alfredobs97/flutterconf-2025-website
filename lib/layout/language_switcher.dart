import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_lucide/jaspr_lucide.dart' as lucide;

import '../components/ui/button.dart';
import '../components/ui/dropdown_menu.dart';
import '../l10n/locale.dart';

const _languages = [
  (code: 'es', name: 'Español', flag: '🇪🇸'),
  (code: 'en', name: 'English', flag: '🇬🇧'),
];

class LanguageSwitcher extends StatelessComponent {
  const LanguageSwitcher({super.key});

  @override
  Component build(BuildContext context) {
    final locale = context.locale;
    final current = _languages.firstWhere((l) => l.code == locale, orElse: () => _languages.first);

    return DropdownMenu([
      DropdownMenuTrigger(
        classes: buttonClasses(variant: ButtonVariant.ghost, size: ButtonSize.sm, className: 'gap-2'),
        [
          lucide.Globe(classes: 'h-4 w-4'),
          span(classes: 'hidden sm:inline', [.text('${current.flag} ${current.code.toUpperCase()}')]),
          span(classes: 'sm:hidden', [.text(current.flag)]),
        ],
      ),
      DropdownMenuContent(align: DropdownAlign.end, [
        for (final lang in _languages)
          DropdownMenuItem(
            onClick: () => context.changeLanguage(lang.code),
            classes: locale == lang.code ? 'bg-accent' : null,
            [
              span(classes: 'mr-2', [.text(lang.flag)]),
              .text(lang.name),
            ],
          ),
      ]),
    ]);
  }
}
