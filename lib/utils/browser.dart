/// Safe browser helpers usable from code shared with the server.
///
/// Every access to the DOM is guarded by [kIsWeb], so importing this file on the
/// server (pre-rendering) is fine and the helpers become no-ops there.
library;

import 'dart:async';

import 'package:jaspr/jaspr.dart' show kIsWeb;
import 'package:universal_web/js_interop.dart';
import 'package:universal_web/web.dart' as web;

/// Cancels a listener registered with one of the `on...` helpers.
typedef Unsubscribe = void Function();

void _noop() {}

// ---------------------------------------------------------------- cookies

/// Reads cookie [name], or `null` if absent (always `null` on the server).
String? getCookie(String name) {
  if (!kIsWeb) return null;
  for (final part in web.document.cookie.split(';')) {
    final index = part.indexOf('=');
    if (index < 0) continue;
    if (part.substring(0, index).trim() == name) {
      return Uri.decodeComponent(part.substring(index + 1).trim());
    }
  }
  return null;
}

/// Sets cookie [name]. Defaults: `path=/`, one year, `SameSite=Lax`.
void setCookie(String name, String value, {int maxAgeSeconds = 31536000, String path = '/'}) {
  if (!kIsWeb) return;
  web.document.cookie = '$name=${Uri.encodeComponent(value)}; path=$path; max-age=$maxAgeSeconds; SameSite=Lax';
}

// ------------------------------------------------------------- location

/// Value of query parameter [name] in the current URL (`null` on the server).
String? getQueryParam(String name) {
  if (!kIsWeb) return null;
  return Uri.parse(web.window.location.href).queryParameters[name];
}

/// `window.location.pathname` ('' on the server).
String getPathname() => kIsWeb ? web.window.location.pathname : '';

/// `window.location.search` without the leading `?` ('' on the server).
String getSearch() {
  if (!kIsWeb) return '';
  final search = web.window.location.search;
  return search.startsWith('?') ? search.substring(1) : search;
}

/// `history.pushState` on the current path with query param [name]=[value] set
/// (other params and the hash are preserved). Does not scroll nor reload.
void pushQueryParam(String name, String value) {
  if (!kIsWeb) return;
  final uri = Uri.parse(web.window.location.href);
  final params = {...uri.queryParameters, name: value};
  final url = uri.replace(queryParameters: params).toString();
  web.window.history.pushState(null, '', url);
}

/// Pushes `?lang=<lang>` into the URL (see [pushQueryParam]).
void pushLangToUrl(String lang) => pushQueryParam('lang', lang);

/// Browser language, language part only and lowercase (e.g. `en` for `en-US`).
/// `null` on the server.
String? navigatorLanguage() {
  if (!kIsWeb) return null;
  final lang = web.window.navigator.language;
  return lang.split('-').first.toLowerCase();
}

// ------------------------------------------------------------- clipboard

/// Writes [text] to the clipboard. Returns whether it succeeded.
Future<bool> copyToClipboard(String text) async {
  if (!kIsWeb) return false;
  try {
    await web.window.navigator.clipboard.writeText(text).toDart;
    return true;
  } catch (_) {
    return false;
  }
}

// ---------------------------------------------------------------- scroll

/// Current `window.scrollY` (0 on the server).
double scrollY() => kIsWeb ? web.window.scrollY : 0;

/// Listens to `window` scroll events; [onScroll] gets the current `scrollY`.
/// Returns an [Unsubscribe] to call from `dispose`.
Unsubscribe addScrollListener(void Function(double scrollY) onScroll) {
  if (!kIsWeb) return _noop;
  final sub = web.EventStreamProviders.scrollEvent.forTarget(web.window).listen((_) => onScroll(web.window.scrollY));
  return () => sub.cancel();
}

// ---------------------------------------------------- document listeners

/// Listens to `keydown` on the document and calls [onKey] with `KeyboardEvent.key`
/// (e.g. `'Escape'`). Returns an [Unsubscribe].
Unsubscribe addKeyDownListener(void Function(String key) onKey) {
  if (!kIsWeb) return _noop;
  final sub = web.EventStreamProviders.keyDownEvent.forTarget(web.document).listen((e) => onKey(e.key));
  return () => sub.cancel();
}

/// Convenience: calls [onEscape] when Escape is pressed.
Unsubscribe addEscapeListener(void Function() onEscape) => addKeyDownListener((key) {
  if (key == 'Escape') onEscape();
});

/// Listens to `click` on the document. [onClick] receives the raw event as
/// [Object]; use [eventTargetWithin] to check where it happened.
Unsubscribe addDocumentClickListener(void Function(Object event) onClick) {
  if (!kIsWeb) return _noop;
  final sub = web.EventStreamProviders.clickEvent.forTarget(web.document).listen(onClick);
  return () => sub.cancel();
}

/// Whether the target of a DOM [event] is inside an element matching CSS [selector].
bool eventTargetWithin(Object event, String selector) {
  if (!kIsWeb) return false;
  final target = (event as web.Event).target;
  if (target == null || !target.isA<web.Element>()) return false;
  return (target as web.Element).closest(selector) != null;
}

/// Locks/unlocks page scrolling (used by Dialog and Sheet).
void setBodyScrollLock(bool locked) {
  if (!kIsWeb) return;
  web.document.body?.style.overflow = locked ? 'hidden' : '';
}

// ------------------------------------------------------------- analytics

@JS('gtag')
external JSAny? get _gtag;

/// Calls `window.gtag('event', name, params)` only if `gtag` exists and is a
/// function (it is defined by Firebase Analytics once initialised). Never throws.
void gtagEvent(String name, [Map<String, Object?>? params]) {
  if (!kIsWeb) return;
  try {
    final gtag = _gtag;
    if (gtag == null || !gtag.typeofEquals('function')) return;
    (gtag as JSFunction).callAsFunction(null, 'event'.toJS, name.toJS, params?.jsify());
  } catch (_) {
    // Analytics must never break the page.
  }
}

/// Sends a `page_view` event for the current path/query via [gtagEvent].
void gtagPageView() => gtagEvent('page_view', {'page_path': getPathname(), 'page_search': getSearch()});
