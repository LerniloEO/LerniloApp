import 'package:flutter/material.dart';
import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:provider/provider.dart';

import 'package:lernilo/provider/theme_provider.dart';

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
                    onPressed: (context) {
                      _showThemeModeDialog(context);
                    },
                  ),
                ],
              ),
              SettingsSection(
                title: TText('settings-language'),
                tiles: [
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
                    onPressed: (context) {
                      _showLanguageDialog(context);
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

  void _showThemeModeDialog(BuildContext context) {
    final themeProvider = context.read<ThemeProvider>();
    final current = themeProvider.themeMode;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: TText("settings-appearance-theme-mode-select-label"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: TText("settings-appearance-theme-mode-light"),
              trailing: current == ThemeMode.light
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                themeProvider.setThemeMode(ThemeMode.light);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              title: TText("settings-appearance-theme-mode-dark"),
              trailing: current == ThemeMode.dark
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                themeProvider.setThemeMode(ThemeMode.dark);
                Navigator.of(context).pop();
              },
            ),
            ListTile(
              title: TText("settings-appearance-theme-mode-system"),
              trailing: current == ThemeMode.system
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                themeProvider.setThemeMode(ThemeMode.system);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final translationProvider = context.read<TranslationProvider>();
    final current = translationProvider.currentLocale;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: TText("settings-language-select-label"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: translationProvider.availableLocales.map((locale) {
            return ListTile(
              title: Text(translationProvider.getLocaleName(locale)),
              trailing: current == locale ? const Icon(Icons.check) : null,
              onTap: () {
                translationProvider.switchLocale(locale);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}
