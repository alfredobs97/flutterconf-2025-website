/// Events sent to Firebase Analytics (the GA4 property of the Firebase project) through `gtag`.
///
/// Each action has its own event name, so it shows up on its own in Firebase console → Analytics → Events.
/// Every event also carries `page_location` automatically (the page where it happened). The parameters below
/// (`edition`, `source`, ...) are only available in reports once they are registered as event-scoped custom
/// dimensions in Firebase console → Analytics → Custom definitions.
///
/// `page_view` is not sent from here: Firebase Analytics logs it on its own when it starts on each page.
library;

import 'package:jaspr/jaspr.dart' show EventCallback;

import 'browser.dart';

/// Where a click happened, sent as the `source` parameter.
enum ClickSource { hero, pastEvent, sponsors, header, mobileMenu, footer, contact, aboutUs, page2025 }

/// `events:` map that logs [track] on click and lets the link navigate. Use it instead of `onClick` on an `<a>`:
/// Jaspr's `onClick` calls `preventDefault` on anchors, which cancels the navigation.
Map<String, EventCallback> trackClick(void Function() track) => {'click': (_) => track()};

abstract final class Analytics {
  static String _source(ClickSource source) => switch (source) {
    ClickSource.hero => 'hero',
    ClickSource.pastEvent => 'past_event',
    ClickSource.sponsors => 'sponsors',
    ClickSource.header => 'header',
    ClickSource.mobileMenu => 'mobile_menu',
    ClickSource.footer => 'footer',
    ClickSource.contact => 'contact',
    ClickSource.aboutUs => 'about_us',
    ClickSource.page2025 => 'page_2025',
  };

  /// Link to the recorded talks (YouTube playlist) of an edition.
  static void watchTalks(int edition, ClickSource source) =>
      gtagEvent('watch_talks', {'edition': edition, 'source': _source(source)});

  /// Link to a photo album. [labelKey] is the album's translation key; its last segment names the album
  /// (`students`, `professionals`, `viewAlbum`).
  static void viewAlbum(int edition, String labelKey, ClickSource source) => gtagEvent('view_album', {
    'edition': edition,
    'album': labelKey.split('.').last,
    'source': _source(source),
  });

  /// Link to the page of a past edition (`/2026`, `/2025`).
  static void viewEdition(int edition, ClickSource source) =>
      gtagEvent('view_edition', {'edition': edition, 'source': _source(source)});

  /// Registration form of an edition.
  static void register(int edition, ClickSource source) =>
      gtagEvent('register_click', {'edition': edition, 'source': _source(source)});

  /// "Become a sponsor" button of the hero (it scrolls to the sponsors section).
  static void sponsorCta(int edition) => gtagEvent('sponsor_cta', {'edition': edition});

  /// Sponsor dossier. [event] is the dossier's own event name (`EditionLink.gtagEvent`, e.g.
  /// `c4_sponsors_dossier_en`), kept so that its history in Analytics continues.
  static void sponsorDossier(String event, int edition, ClickSource source) =>
      gtagEvent(event, {'edition': edition, 'source': _source(source)});

  /// Logo of a sponsor (link to its website).
  static void sponsorClick(String sponsor, int edition) =>
      gtagEvent('sponsor_click', {'sponsor': sponsor, 'edition': edition});

  /// Social network profile: `x`, `linkedin` or `instagram`.
  static void socialClick(String network, ClickSource source) =>
      gtagEvent('social_click', {'network': network, 'source': _source(source)});

  /// Contact email: `mailto` (send button) or `copy` (copy to clipboard).
  static void contactEmail(String method) => gtagEvent('contact_email', {'method': method});

  /// FAQ question opened. [question] is cut to 100 characters, the limit of a parameter value.
  static void faqOpen(int edition, String question) => gtagEvent('faq_open', {
    'edition': edition,
    'question': question.length > 100 ? question.substring(0, 100) : question,
  });

  /// Language picked in the language switcher.
  static void changeLanguage(String language) => gtagEvent('change_language', {'language': language});
}
