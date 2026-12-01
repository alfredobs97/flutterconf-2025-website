// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:flutterconf_website/pages/about_us_page.dart' as _about_us_page;
import 'package:flutterconf_website/pages/code_of_conduct_page.dart'
    as _code_of_conduct_page;
import 'package:flutterconf_website/pages/community_page.dart'
    as _community_page;
import 'package:flutterconf_website/pages/edition_2025_page.dart'
    as _edition_2025_page;
import 'package:flutterconf_website/pages/home_page.dart' as _home_page;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _about_us_page.AboutUsPage: ClientTarget<_about_us_page.AboutUsPage>(
      'about_us_page',
    ),
    _code_of_conduct_page.CodeOfConductPage:
        ClientTarget<_code_of_conduct_page.CodeOfConductPage>(
          'code_of_conduct_page',
        ),
    _community_page.CommunityPage: ClientTarget<_community_page.CommunityPage>(
      'community_page',
    ),
    _edition_2025_page.Edition2025Page:
        ClientTarget<_edition_2025_page.Edition2025Page>('edition_2025_page'),
    _home_page.HomePage: ClientTarget<_home_page.HomePage>('home_page'),
  },
);
