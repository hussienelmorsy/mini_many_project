// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Mini & Many`
  String get appTitle {
    return Intl.message('Mini & Many', name: 'appTitle', desc: '', args: []);
  }

  /// `Welcome to Mini & Many`
  String get welcomeTitle {
    return Intl.message(
      'Welcome to Mini & Many',
      name: 'welcomeTitle',
      desc: '',
      args: [],
    );
  }

  /// `At the heart of our hospitality...\nan unforgettable taste`
  String get hospitalityTagline {
    return Intl.message(
      'At the heart of our hospitality...\nan unforgettable taste',
      name: 'hospitalityTagline',
      desc: '',
      args: [],
    );
  }

  /// `From exquisite sweets to savory delights, we craft perfect moments for your guests.`
  String get onboardingDescription {
    return Intl.message(
      'From exquisite sweets to savory delights, we craft perfect moments for your guests.',
      name: 'onboardingDescription',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get getStarted {
    return Intl.message('Get Started', name: 'getStarted', desc: '', args: []);
  }

  /// `Home`
  String get homeTitle {
    return Intl.message('Home', name: 'homeTitle', desc: '', args: []);
  }

  /// `Welcome to the Home Screen`
  String get homeWelcome {
    return Intl.message(
      'Welcome to the Home Screen',
      name: 'homeWelcome',
      desc: '',
      args: [],
    );
  }

  /// `This is the main page of the app. Use the buttons below to navigate or explore features.`
  String get homeDescription {
    return Intl.message(
      'This is the main page of the app. Use the buttons below to navigate or explore features.',
      name: 'homeDescription',
      desc: '',
      args: [],
    );
  }

  /// `Learn More`
  String get learnMore {
    return Intl.message('Learn More', name: 'learnMore', desc: '', args: []);
  }

  /// `Made for memorable gatherings`
  String get greetingTitle {
    return Intl.message(
      'Made for memorable gatherings',
      name: 'greetingTitle',
      desc: '',
      args: [],
    );
  }

  /// `Discover elegant sweets and savory selections crafted for your guests.`
  String get greetingSubtitle {
    return Intl.message(
      'Discover elegant sweets and savory selections crafted for your guests.',
      name: 'greetingSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Where should we deliver?`
  String get deliveryQuestion {
    return Intl.message(
      'Where should we deliver?',
      name: 'deliveryQuestion',
      desc: '',
      args: [],
    );
  }

  /// `Choose your area to see accurate availability and delivery times.`
  String get deliveryHint {
    return Intl.message(
      'Choose your area to see accurate availability and delivery times.',
      name: 'deliveryHint',
      desc: '',
      args: [],
    );
  }

  /// `Current location`
  String get currentLocation {
    return Intl.message(
      'Current location',
      name: 'currentLocation',
      desc: '',
      args: [],
    );
  }

  /// `Choose area`
  String get chooseArea {
    return Intl.message('Choose area', name: 'chooseArea', desc: '', args: []);
  }

  /// `Hospitality, beautifully served`
  String get signatureTitle {
    return Intl.message(
      'Hospitality, beautifully served',
      name: 'signatureTitle',
      desc: '',
      args: [],
    );
  }

  /// `Curated flavors for every table and every celebration.`
  String get signatureSubtitle {
    return Intl.message(
      'Curated flavors for every table and every celebration.',
      name: 'signatureSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Explore the menu`
  String get exploreMenu {
    return Intl.message(
      'Explore the menu',
      name: 'exploreMenu',
      desc: '',
      args: [],
    );
  }

  /// `Most ordered`
  String get popularTitle {
    return Intl.message(
      'Most ordered',
      name: 'popularTitle',
      desc: '',
      args: [],
    );
  }

  /// `Customer favorites, ready for your next gathering.`
  String get popularSubtitle {
    return Intl.message(
      'Customer favorites, ready for your next gathering.',
      name: 'popularSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Browse categories`
  String get categoriesTitle {
    return Intl.message(
      'Browse categories',
      name: 'categoriesTitle',
      desc: '',
      args: [],
    );
  }

  /// `Our menu`
  String get menuTitle {
    return Intl.message('Our menu', name: 'menuTitle', desc: '', args: []);
  }

  /// `Find the perfect selection for every occasion.`
  String get menuSubtitle {
    return Intl.message(
      'Find the perfect selection for every occasion.',
      name: 'menuSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Search products`
  String get searchProducts {
    return Intl.message(
      'Search products',
      name: 'searchProducts',
      desc: '',
      args: [],
    );
  }

  /// `All`
  String get allCategories {
    return Intl.message('All', name: 'allCategories', desc: '', args: []);
  }

  /// `Home`
  String get navHome {
    return Intl.message('Home', name: 'navHome', desc: '', args: []);
  }

  /// `Menu`
  String get navMenu {
    return Intl.message('Menu', name: 'navMenu', desc: '', args: []);
  }

  /// `Orders`
  String get navOrders {
    return Intl.message('Orders', name: 'navOrders', desc: '', args: []);
  }

  /// `Profile`
  String get navProfile {
    return Intl.message('Profile', name: 'navProfile', desc: '', args: []);
  }

  /// `Your cart`
  String get cartTitle {
    return Intl.message('Your cart', name: 'cartTitle', desc: '', args: []);
  }

  /// `Your cart is waiting`
  String get emptyCartTitle {
    return Intl.message(
      'Your cart is waiting',
      name: 'emptyCartTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add something delightful from the menu.`
  String get emptyCartSubtitle {
    return Intl.message(
      'Add something delightful from the menu.',
      name: 'emptyCartSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Continue to checkout`
  String get checkout {
    return Intl.message(
      'Continue to checkout',
      name: 'checkout',
      desc: '',
      args: [],
    );
  }

  /// `Add to cart`
  String get addToCart {
    return Intl.message('Add to cart', name: 'addToCart', desc: '', args: []);
  }

  /// `Try again`
  String get retry {
    return Intl.message('Try again', name: 'retry', desc: '', args: []);
  }

  /// `We couldn't load the menu`
  String get loadErrorTitle {
    return Intl.message(
      'We couldn\'t load the menu',
      name: 'loadErrorTitle',
      desc: '',
      args: [],
    );
  }

  /// `Please check your connection and try again.`
  String get loadErrorSubtitle {
    return Intl.message(
      'Please check your connection and try again.',
      name: 'loadErrorSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `No products found`
  String get noResultsTitle {
    return Intl.message(
      'No products found',
      name: 'noResultsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Try another search or category.`
  String get noResultsSubtitle {
    return Intl.message(
      'Try another search or category.',
      name: 'noResultsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Your orders`
  String get ordersTitle {
    return Intl.message('Your orders', name: 'ordersTitle', desc: '', args: []);
  }

  /// `No orders yet`
  String get ordersEmptyTitle {
    return Intl.message(
      'No orders yet',
      name: 'ordersEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your current and previous orders will appear here.`
  String get ordersEmptySubtitle {
    return Intl.message(
      'Your current and previous orders will appear here.',
      name: 'ordersEmptySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Your profile`
  String get profileTitle {
    return Intl.message(
      'Your profile',
      name: 'profileTitle',
      desc: '',
      args: [],
    );
  }

  /// `A smoother experience awaits`
  String get signInTitle {
    return Intl.message(
      'A smoother experience awaits',
      name: 'signInTitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in to save addresses, follow orders, and reorder in seconds.`
  String get signInSubtitle {
    return Intl.message(
      'Sign in to save addresses, follow orders, and reorder in seconds.',
      name: 'signInSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Sign in`
  String get signIn {
    return Intl.message('Sign in', name: 'signIn', desc: '', args: []);
  }

  /// `Favorites`
  String get favorites {
    return Intl.message('Favorites', name: 'favorites', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Contact us`
  String get contactUs {
    return Intl.message('Contact us', name: 'contactUs', desc: '', args: []);
  }

  /// `Available after connecting the backend`
  String get comingSoon {
    return Intl.message(
      'Available after connecting the backend',
      name: 'comingSoon',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
