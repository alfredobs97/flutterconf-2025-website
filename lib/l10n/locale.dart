/// Client-side i18n (replacement for react-i18next).
///
/// Wrap the page in a [LocaleProvider] (done by `SiteLayout`) and read strings with
/// `context.t('hero.register')`, lists with `context.tList('info.faq')`, the current
/// language with `context.locale` and switch with `context.changeLanguage('en')`.
library;

import 'package:jaspr/jaspr.dart';

import '../utils/analytics.dart';
import '../utils/browser.dart';
import 'translations_en.dart';
import 'translations_es.dart';

const List<String> supportedLocales = ['es', 'en'];
const String defaultLocale = 'es';

const Map<String, Map<String, Object?>> _translations = {'es': translationsEs, 'en': translationsEn};

Object? _lookup(String locale, String key) {
  Object? current = _translations[locale];
  for (final part in key.split('.')) {
    if (current is Map<String, Object?>) {
      current = current[part];
    } else {
      return null;
    }
  }
  return current;
}

/// Translates [key] (dot-separated) into [locale]. Falls back to `es`, then to the key itself.
String translate(String locale, String key) {
  final value = _lookup(locale, key) ?? _lookup(defaultLocale, key);
  return value is String ? value : key;
}

/// Equivalent of i18next `returnObjects: true` for list values (empty list if missing).
List<Object?> translateList(String locale, String key) {
  final value = _lookup(locale, key) ?? _lookup(defaultLocale, key);
  return value is List ? value : const [];
}

/// Exposes the current locale to the subtree.
class LocaleScope extends InheritedComponent {
  const LocaleScope({required this.locale, required void Function(String) onChange, required super.child, super.key})
    : _onChange = onChange;

  final String locale;
  final void Function(String) _onChange;

  /// Translates [key] in the current locale (returns the key if missing).
  String t(String key) => translate(locale, key);

  /// List value for [key] (e.g. FAQ items are `Map<String, Object?>` with `question`/`answer`).
  List<Object?> list(String key) => translateList(locale, key);

  /// Switches language: updates state, cookie `user_lang`, URL `?lang=` (pushState),
  /// `<html lang>` and sends a `page_view` through gtag.
  void changeLanguage(String lang) => _onChange(lang);

  static LocaleScope? maybeOf(BuildContext context) => context.dependOnInheritedComponentOfExactType<LocaleScope>();

  static LocaleScope of(BuildContext context) {
    final scope = maybeOf(context);
    assert(scope != null, 'No LocaleScope found in context. Wrap the page in SiteLayout / LocaleProvider.');
    return scope!;
  }

  @override
  bool updateShouldNotify(LocaleScope oldComponent) => oldComponent.locale != locale;
}

/// Ergonomic accessors; all of them register a dependency on the locale.
extension LocaleContext on BuildContext {
  /// Translated string for [key].
  String t(String key) {
    final scope = LocaleScope.maybeOf(this);
    return scope != null ? scope.t(key) : translate(defaultLocale, key);
  }

  /// Translated string for [key], or `null` when the key doesn't exist (optional, per-edition texts).
  String? tOrNull(String key) {
    final value = t(key);
    return value == key ? null : value;
  }

  /// Translated list for [key].
  List<Object?> tList(String key) {
    final scope = LocaleScope.maybeOf(this);
    return scope != null ? scope.list(key) : translateList(defaultLocale, key);
  }

  /// Current language code (`es` or `en`).
  String get locale => LocaleScope.maybeOf(this)?.locale ?? defaultLocale;

  void changeLanguage(String lang) => LocaleScope.maybeOf(this)?.changeLanguage(lang);
}

/// Holds the locale state and provides a [LocaleScope]. Pre-renders in Spanish; on the
/// client detects: `?lang` -> cookie `user_lang` -> navigator.language -> `es`.
class LocaleProvider extends StatefulComponent {
  const LocaleProvider({required this.child, super.key});

  final Component child;

  @override
  State<LocaleProvider> createState() => _LocaleProviderState();
}

class _LocaleProviderState extends State<LocaleProvider> {
  String _locale = defaultLocale;

  static String? _valid(String? lang) => lang != null && supportedLocales.contains(lang) ? lang : null;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _locale =
          _valid(getQueryParam('lang')) ??
          _valid(getCookie('user_lang')) ??
          _valid(navigatorLanguage()) ??
          defaultLocale;
    }
  }

  void _changeLanguage(String lang) {
    if (!supportedLocales.contains(lang)) return;
    setState(() => _locale = lang);
    setCookie('user_lang', lang);
    pushLangToUrl(lang);
    Analytics.changeLanguage(lang);
  }

  @override
  Component build(BuildContext context) {
    return .fragment([
      Document.html(attributes: {'lang': _locale}),
      LocaleScope(locale: _locale, onChange: _changeLanguage, child: component.child),
    ]);
  }
}
