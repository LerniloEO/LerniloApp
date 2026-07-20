import 'package:flutter/material.dart';
import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import 'package:lernilo/provider/theme_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:provider/provider.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("nav-settings")),
      body: SafeArea(
        child: Center(
          child: SettingsList(
            sections: [
              SettingsSection(
                title: TText('settings-appearance'),
                tiles: [
                  SettingsTile.navigation(
                    leading: const Icon(Icons.brightness_6),
                    title: TText("settings-appearance-theme-mode"),
                    value: Consumer2<ThemeProvider, TranslationProvider>(
                      builder: (_, themeProvider, translationProvider, _) =>
                          Text(
                            translationProvider.t("settings-theme", {
                              "themeMode": themeModeToString(
                                themeProvider.themeMode,
                              ),
                            }),
                          ),
                    ),
                    onPressed: (context) async {
                      await _showThemeSelection(context);
                    },
                  ),
                  SettingsTile.navigation(
                    leading: const Icon(Icons.language),
                    title: TText("settings-language"),
                    value: Consumer<TranslationProvider>(
                      builder: (_, translationProvider, _) => Text(
                        translationProvider.getLocaleName(
                          translationProvider.currentLocale,
                        ),
                      ),
                    ),
                    onPressed: (context) async {
                      await _showLanguageSelection(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showThemeSelection(BuildContext context) async {
    final themeProvider = context.read<ThemeProvider>();
    final currentTheme = themeProvider.themeMode;

    final theme = await showPicker(
      context: context,
      values: ThemeMode.values,
      currentValue: currentTheme,
      labelBuilder: (theme) {
        switch (theme) {
          case ThemeMode.system:
            return TText("settings-appearance-theme-mode-system");
          case ThemeMode.light:
            return TText("settings-appearance-theme-mode-light");
          case ThemeMode.dark:
            return TText("settings-appearance-theme-mode-dark");
        }
      },
    );
    if (theme != null) {
      themeProvider.setThemeMode(theme);
    }
  }

  Future<void> _showLanguageSelection(BuildContext context) async {
    final translationProvider = context.read<TranslationProvider>();
    final currentLocale = translationProvider.currentLocale;

    final locale = await showPicker(
      context: context,
      values: translationProvider.availableLocales,
      currentValue: currentLocale,
      labelBuilder: (locale) => Text(translationProvider.getLocaleName(locale)),
    );
    if (locale != null) {
      translationProvider.switchLocale(locale);
    }
  }

  Future<T?> showPicker<T>({
    required BuildContext context,
    required List<T> values,
    required T currentValue,
    required Widget Function(T) labelBuilder,
  }) {
    return showModalBottomSheet<T>(
      showDragHandle: true,
      enableDrag: true,
      context: context,
      builder: (context) {
        return RadioGroup<T>(
          groupValue: currentValue,
          onChanged: (value) => Navigator.pop(context, value),
          child: SafeArea(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final value in values)
                  RadioListTile<T>(value: value, title: labelBuilder(value)),
              ],
            ),
          ),
        );
      },
    );
  }
}
