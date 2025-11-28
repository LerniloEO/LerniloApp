import 'package:flutter/material.dart';
import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import 'package:provider/provider.dart';
import 'package:vokabeltrainerapp/translation_provider.dart';

import 'theme_provider.dart';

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
                    value: Text(
                      _getThemeModeName(
                        context.watch<ThemeProvider>().themeMode,
                      ),
                    ),
                    onPressed: (context) {
                      _showThemeModeDialog(context);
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

  String _getThemeModeName(ThemeMode mode) {
    final asString = themeModeToString(mode);
    return asString[0].toUpperCase() + asString.substring(1);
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
              },
            ),
            ListTile(
              title: TText("settings-appearance-theme-mode-dark"),
              trailing: current == ThemeMode.dark
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                themeProvider.setThemeMode(ThemeMode.dark);
              },
            ),
            ListTile(
              title: TText("settings-appearance-theme-mode-system"),
              trailing: current == ThemeMode.system
                  ? const Icon(Icons.check)
                  : null,
              onTap: () {
                themeProvider.setThemeMode(ThemeMode.system);
              },
            ),
          ],
        ),
      ),
    );
  }
}
// TODO: add language settings