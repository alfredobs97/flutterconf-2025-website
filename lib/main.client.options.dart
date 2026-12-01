// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/client.dart';

import 'package:flutterconf_website/pages/about_us_page.dart'
    deferred as _about_us_page;
import 'package:flutterconf_website/pages/code_of_conduct_page.dart'
    deferred as _code_of_conduct_page;
import 'package:flutterconf_website/pages/community_page.dart'
    deferred as _community_page;
import 'package:flutterconf_website/pages/edition_2025_page.dart'
    deferred as _edition_2025_page;
import 'package:flutterconf_website/pages/edition_page.dart'
    deferred as _edition_page;

/// Default [ClientOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.client.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultClientOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ClientOptions get defaultClientOptions => ClientOptions(
  clients: {
    'about_us_page': ClientLoader(
      (p) => _about_us_page.AboutUsPage(),
      loader: _about_us_page.loadLibrary,
    ),
    'code_of_conduct_page': ClientLoader(
      (p) => _code_of_conduct_page.CodeOfConductPage(),
      loader: _code_of_conduct_page.loadLibrary,
    ),
    'community_page': ClientLoader(
      (p) => _community_page.CommunityPage(),
      loader: _community_page.loadLibrary,
    ),
    'edition_2025_page': ClientLoader(
      (p) => _edition_2025_page.Edition2025Page(),
      loader: _edition_2025_page.loadLibrary,
    ),
    'edition_page': ClientLoader(
      (p) => _edition_page.EditionPage(year: p['year'] as int),
      loader: _edition_page.loadLibrary,
    ),
  },
);
