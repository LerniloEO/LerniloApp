import 'package:fluent/fluent.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TranslationProvider extends ChangeNotifier {
  bool _initialized = false;
  List<String> availableLocales = [];
  final Map<String, FluentBundle> _bundles = {};
  final Map<String, String> _localeNames = {};

  String currentLocale = 'en';

  Future<void> initialize() async {
    final localesContent = await rootBundle.loadString(
      "assets/i18n/locales.txt",
    );

    final lines = localesContent
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty);

    for (var line in lines) {
      final parts = line.split(':');
      final locale = parts[0].trim();
      final name = parts[1].trim();
      availableLocales.add(locale);
      _localeNames[locale] = name;
    }

    // Locales not recognized by the intl package need a fallback
    const unsupportedLocales = {'eo'};
    const fallbackLocale = 'en';

    for (var locale in availableLocales) {
      final ftlString = await rootBundle.loadString("assets/i18n/$locale.ftl");
      // Use fallback locale for FluentBundle if the locale is not supported by intl
      final bundleLocale = unsupportedLocales.contains(locale)
          ? fallbackLocale
          : locale;
      final bundle = FluentBundle(bundleLocale);
      bundle.addMessages(ftlString);
      _bundles[locale] = bundle;
    }

    _loadCurrentLocale();
    _initialized = true;
  }

  String getLocaleName(String locale) {
    return _localeNames[locale] ?? locale;
  }

  String translate(String messageId, [Map<String, Object>? args]) {
    if (!_initialized) {
      throw Exception('Translator not initialized');
    }
    final bundle = _bundles[currentLocale];
    if (bundle == null) {
      throw Exception('No bundle for locale $currentLocale');
    }

    final result = bundle.format(messageId, args: args ?? {});
    return result ?? '[$messageId]';
  }

  String t(String messageId, [Map<String, Object>? args]) {
    return translate(messageId, args);
  }

  void switchLocale(String locale) {
    if (!_bundles.containsKey(locale)) {
      throw Exception('Locale $locale not available');
    }
    _saveCurrentLocale(locale);
    currentLocale = locale;
    notifyListeners();
  }

  Future<void> _saveCurrentLocale(String locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_locale', locale);
  }

  Future<void> _loadCurrentLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final locale = prefs.getString('app_locale');
    if (locale != null && _bundles.containsKey(locale)) {
      currentLocale = locale;
      notifyListeners();
    }
  }
}

class TText extends StatelessWidget {
  final String messageId;
  final Map<String, Object>? args;

  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final Locale? locale;
  final bool? softWrap;
  final TextOverflow? overflow;
  final TextScaler? textScaler;
  final int? maxLines;
  final String? semanticsLabel;
  final String? semanticsIdentifier;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;

  const TText(
    this.messageId, {
    this.args,
    super.key,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.semanticsIdentifier,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
  });

  @override
  Widget build(BuildContext context) {
    final translator = Provider.of<TranslationProvider>(context);
    final translatedText = translator.translate(messageId, args);
    return Text(
      translatedText,
      style: style,
      strutStyle: strutStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
    );
  }
}
