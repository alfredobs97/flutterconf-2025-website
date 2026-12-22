/// Search engine and social sharing metadata of each route.
///
/// Rendered only on the server (from `App`), so it is always in Spanish like the rest of the pre-rendered HTML.
library;

import 'dart:convert';

import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'editions/edition.dart';
import 'editions/registry.dart';
import 'l10n/locale.dart';

/// Canonical origin. The site is also reachable on the Firebase domains, which must not compete with it.
const siteUrl = 'https://flutterconf.es';

String _t(String key) => translate(defaultLocale, key);

/// `<title>` for the page whose translations live under [seoKey], e.g. `seo.aboutUs` or `edition2027.seo`.
String seoTitle(String seoKey) => _t('$seoKey.title');

/// Adds description, canonical, Open Graph / Twitter card and JSON-LD to `<head>`.
class Seo extends StatelessComponent {
  const Seo({required this.path, required this.seoKey, this.edition, super.key});

  final String path;
  final String seoKey;

  /// Edition shown on the page: it provides the image and the `Event` data.
  final Edition? edition;

  @override
  Component build(BuildContext context) {
    final edition = this.edition;
    final title = seoTitle(seoKey);
    final description = _t('$seoKey.description');
    final url = '$siteUrl$path';
    final image = _socialImage((edition ?? currentEdition).heroImage);

    return Document.head(
      meta: {'description': description, 'twitter:card': 'summary_large_image', 'twitter:site': '@flutterconfes'},
      children: [
        link(rel: 'canonical', href: url),
        _property('og:type', 'website'),
        _property('og:site_name', _t('site.name')),
        _property('og:locale', 'es_ES'),
        _property('og:url', url),
        _property('og:title', title),
        _property('og:description', description),
        _property('og:image', image),
        _property('og:image:width', '1200'),
        _property('og:image:height', '630'),
        if (path == '/')
          _jsonLd({
            '@type': 'WebSite',
            'name': _t('site.name'),
            'url': '$siteUrl/',
          }),
        if (edition != null) _jsonLd(_event(edition, url, description, image)),
      ],
    );
  }

  static Map<String, Object?> _event(Edition edition, String url, String description, String image) => {
    '@type': 'Event',
    'name': edition.title,
    'description': description,
    'url': url,
    'image': [image],
    'startDate': edition.startDate,
    'endDate': edition.endDate,
    'eventStatus': 'https://schema.org/EventScheduled',
    'eventAttendanceMode': 'https://schema.org/OfflineEventAttendanceMode',
    'location': {
      '@type': 'Place',
      'name': edition.venues.isEmpty ? 'Málaga' : edition.venues.first.name,
      'address': {
        '@type': 'PostalAddress',
        'addressLocality': 'Málaga',
        'addressRegion': 'Andalucía',
        'addressCountry': 'ES',
      },
    },
    'organizer': {
      '@type': 'Organization',
      'name': _t('site.name'),
      'url': '$siteUrl/',
      'sameAs': [
        'https://x.com/flutterconfes',
        'https://www.linkedin.com/company/flutterconf-es',
        'https://www.instagram.com/flutterconfdev/',
      ],
    },
  };

  static Component _property(String property, String content) =>
      meta(content: content, attributes: {'property': property});

  /// `script(content:)` is not HTML-escaped, so `<` is escaped to keep the text from closing the tag.
  static Component _jsonLd(Map<String, Object?> data) => script(
    attributes: {'type': 'application/ld+json'},
    content: jsonEncode({'@context': 'https://schema.org', ...data}).replaceAll('<', r'\u003c'),
  );

  /// 1200x630 crop of a Cloudinary [url], the size social networks expect.
  static String _socialImage(String url) =>
      url.replaceFirst('/image/upload/', '/image/upload/c_fill,g_auto,w_1200,h_630,f_jpg,q_auto/');
}
