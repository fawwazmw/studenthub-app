// Stub for slang i18n package

import 'dart:async';
import 'package:flutter/widgets.dart';

// Note: AppLocale is defined in generated strings.g.dart, not here

/// Base mixin for AppLocale enum
/// Provides common functionality for locale handling
mixin BaseAppLocale<TEnum, TTranslation> {
  /// Language code (e.g., 'en', 'ar', 'zh')
  String get languageCode;
  
  /// Optional script code (e.g., 'Hans', 'Hant')
  String? get scriptCode;
  
  /// Optional country code (e.g., 'US', 'BR', 'CN')
  String? get countryCode;
  
  /// Get the language tag (e.g., 'en', 'pt_BR', 'zh_Hans_CN')
  String get languageTag {
    final parts = <String>[languageCode];
    if (scriptCode != null) parts.add(scriptCode!);
    if (countryCode != null) parts.add(countryCode!);
    return parts.join('_');
  }
  
  /// Build the translations for this locale
  Future<TTranslation> build({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
  }) async {
    throw UnimplementedError('build() must be implemented');
  }
  
  /// Build the translations synchronously
  TTranslation buildSync({
    Map<String, Node>? overrides,
    PluralResolver? cardinalResolver,
    PluralResolver? ordinalResolver,
  }) {
    throw UnimplementedError('buildSync() must be implemented');
  }
}

class TranslationProvider {
  const TranslationProvider({required this.child});
  final dynamic child;
}

/// Stub for Node type used in translations
class Node {}

/// Stub for TranslationMetadata used in generated translations
class TranslationMetadata<TLocale, TTranslation> {
  final TLocale? locale;
  final Map<String, Node>? overrides;
  final PluralResolver? cardinalResolver;
  final PluralResolver? ordinalResolver;
  
  const TranslationMetadata({
    this.locale,
    this.overrides,
    this.cardinalResolver,
    this.ordinalResolver,
  });
}

/// Stub for InlineSpanBuilder used in rich text translations
typedef InlineSpanBuilder = InlineSpan Function(String text);

/// Stub for PluralResolver
typedef PluralResolver = String Function(int count);

/// Base class for translations - must be implemented by translation classes
abstract class BaseTranslations<TLocale, TTranslation> {
  // This is just a marker interface for type safety
}

/// Base class for translation utilities
/// NOTE: This is an EMPTY base class. All functionality must be implemented
/// in the subclass to avoid conflicts between static and instance members.
class BaseAppLocaleUtils<TEnum, TTranslation> {
  final TEnum baseLocale;
  final List<TEnum> locales;
  
  const BaseAppLocaleUtils({
    required this.baseLocale,
    required this.locales,
  });
  
  // NO METHODS OR GETTERS DEFINED HERE
  // All functionality must be implemented in the subclass
}

/// Base class for translation provider
abstract class BaseTranslationProvider<TLocale, TTranslation> extends InheritedWidget {
  final dynamic settings;
  
  const BaseTranslationProvider({
    Key? key,
    required this.settings,
    required Widget child,
  }) : super(key: key, child: child);
  
  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) => false;
}

/// Inherited widget for locale data
class InheritedLocaleData<TLocale, TTranslation> extends InheritedWidget {
  final TTranslation translations;
  
  const InheritedLocaleData({
    Key? key,
    required this.translations,
    required Widget child,
  }) : super(key: key, child: child);
  
  /// Get the Flutter locale from current locale settings
  Locale get flutterLocale {
    // Default to English locale
    return const Locale('en');
  }
  
  static InheritedLocaleData<TLocale, TTranslation> of<TLocale, TTranslation>(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<InheritedLocaleData<TLocale, TTranslation>>();
    if (inherited == null) {
      throw FlutterError('InheritedLocaleData not found in context');
    }
    return inherited;
  }
  
  @override
  bool updateShouldNotify(InheritedLocaleData oldWidget) => translations != oldWidget.translations;
}

/// Base class for Flutter locale settings
/// NOTE: This is an EMPTY base class. All functionality must be implemented
/// in the subclass to avoid conflicts between static and instance members.
/// Generated code will define both static methods and instance methods with
/// the same names, which Dart allows ONLY if they're not inherited.
class BaseFlutterLocaleSettings<TLocale, TTranslation> {
  final dynamic utils;
  final bool lazy;
  
  BaseFlutterLocaleSettings({
    required this.utils,
    this.lazy = true,
    TLocale? currentLocale,
  });
  
  // NO METHODS OR GETTERS DEFINED HERE
  // All functionality must be implemented in the subclass
}
