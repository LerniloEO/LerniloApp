import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

import '../database.dart';
import '../models/course.dart';
import '../provider/api_provider.dart';
import '../provider/settings.dart';
import '../services/practice/progress.dart';
import '../shared_config.dart';
import '../widgets/operations.dart';
import '../widgets/utils.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final lightTheme = SettingsThemeData(
      settingsListBackground: Theme.of(context).scaffoldBackgroundColor,
    );
    final darkTheme = SettingsThemeData(
      settingsListBackground: Theme.of(context).scaffoldBackgroundColor,
    );

    final settingsProvider = context.watch<SettingsProvider>();
    final apiProvider = context.watch<APIProvider>();

    return Scaffold(
      appBar: AppBar(title: TText("nav-settings")),
      body: SafeArea(
        child: Center(
          child: SettingsList(
            lightTheme: lightTheme,
            darkTheme: darkTheme,
            sections: [
              SettingsSection(
                title: TText('settings-appearance'),
                tiles: [
                  SettingsTile.navigation(
                    leading: const Icon(Icons.brightness_6),
                    title: TText("settings-appearance-theme-mode"),
                    value: getThemeLabel(settingsProvider.themeMode),
                    onPressed: (context) async {
                      await _showThemeSelection(context);
                    },
                  ),
                  SettingsTile.switchTile(
                    activeSwitchColor: Theme.of(context).colorScheme.primary,
                    leading: const Icon(Icons.color_lens),
                    initialValue: settingsProvider.automaticColors,
                    onToggle: (value) =>
                        settingsProvider.set(automaticColors: value),
                    title: TText("settings-appearance-theme-automatic-colors"),
                  ),
                  SettingsTile.navigation(
                    leading: const Icon(Icons.language),
                    title: TText("settings-appearance-language"),
                    value: Text(
                      supportedLocales[context.locale] ??
                          context.locale.languageCode,
                    ),
                    onPressed: (context) async {
                      await _showLanguageSelection(context);
                    },
                  ),
                ],
              ),
              SettingsSection(
                title: TText("settings-course"),
                tiles: [
                  SettingsTile.navigation(
                    title: TText("settings-course-language"),
                    leading: Icon(Icons.language),
                    value: apiProvider.course != null
                        ? Text(
                            apiProvider.getLanguageName(
                              apiProvider.course!.lang,
                            ),
                          )
                        : null,
                    onPressed: apiProvider.course != null
                        ? (context) => buildLanguageSettings(
                            context,
                            apiProvider.course!.lang,
                          )
                        : null,
                  ),
                ],
              ),
              SettingsSection(
                title: TText("settings-about"),
                tiles: [
                  SettingsTile.navigation(
                    title: TText("settings-about-mission"),
                  ),
                  SettingsTile.navigation(
                    title: TText("settings-about-sentences"),
                    onPressed: (context) => context.push("/about-sentences"),
                  ),
                  SettingsTile.navigation(
                    title: TText("settings-about-licences"),
                    onPressed: (context) => context.push("/licences"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getThemeLabel(ThemeMode theme) {
    switch (theme) {
      case ThemeMode.system:
        return TText("settings-appearance-theme-mode-system");
      case ThemeMode.light:
        return TText("settings-appearance-theme-mode-light");
      case ThemeMode.dark:
        return TText("settings-appearance-theme-mode-dark");
    }
  }

  Future<void> _showThemeSelection(BuildContext context) async {
    final settingsProvider = context.read<SettingsProvider>();
    final currentTheme = settingsProvider.themeMode;

    final theme = await showPicker(
      context: context,
      values: ThemeMode.values,
      currentValue: currentTheme,
      labelBuilder: getThemeLabel,
    );
    if (theme != null) {
      settingsProvider.set(mode: theme);
    }
  }

  Future<void> _showLanguageSelection(BuildContext context) async {
    final locale = await showPicker<Locale>(
      context: context,
      values: supportedLocales.keys.toList(),
      currentValue: context.locale,
      labelBuilder: (Locale locale) =>
          Text(supportedLocales[locale] ?? locale.languageCode),
    );
    if (locale != null && context.mounted) {
      await context.setLocale(locale);
    }
  }

  Future<T?> showPicker<T>({
    required BuildContext context,
    required List<T> values,
    required T currentValue,
    required Widget Function(T) labelBuilder,
    Widget? title,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 16, right: 8, left: 8),
        actionsPadding: EdgeInsets.only(right: 20, left: 20, bottom: 12),
        content: SingleChildScrollView(
          child: RadioGroup<T>(
            groupValue: currentValue,
            onChanged: (value) => context.pop(value),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 16,
                        right: 16,
                        left: 24,
                        bottom: 16,
                      ),
                      child: title,
                    ),
                  ),
                for (final value in values)
                  RadioListTile<T>(value: value, title: labelBuilder(value)),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            child: TText("button-cancel"),
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }

  Future<void> buildLanguageSettings(
    BuildContext context,
    String currentLang,
  ) async {
    return await showDialog(
      context: context,
      builder: (context) => LanguageSettings(initialLang: currentLang),
    );
  }
}

class LanguageSettings extends StatefulWidget {
  final String initialLang;

  const LanguageSettings({super.key, required this.initialLang});

  @override
  State<LanguageSettings> createState() => _LanguageSettingsState();
}

class _LanguageSettingsState extends State<LanguageSettings> {
  SupportedLanguage? currentValue;
  SupportedLanguage? initialValue;

  @override
  void initState() {
    super.initState();

    final apiProvider = context.read<APIProvider>();

    currentValue = apiProvider.supportedLanguages.firstWhere(
      (l) => l.id == widget.initialLang,
    );
    initialValue = currentValue;
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();

    return AlertDialog(
      contentPadding: EdgeInsets.only(top: 16, right: 8, left: 8, bottom: 8),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TText("settings-course-language"),
          IconButton(
            onPressed: () async {
              await showDownloadLanguages(context);
            },
            icon: Icon(Icons.download),
            tooltip: context.tr("settings-course-language-download"),
          ),
        ],
      ),
      content: RadioGroup<SupportedLanguage>(
        onChanged: (value) => setState(() {
          currentValue = value;
        }),
        groupValue: currentValue,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final supportedLanguage in apiProvider.supportedLanguages)
                RadioListTile(
                  value: supportedLanguage,
                  title: Text(supportedLanguage.name),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          child: TText("button-cancel"),
          onPressed: () => context.pop(),
        ),
        ElevatedButton(
          child: TText("button-ok"),
          onPressed: () async {
            if (currentValue != null &&
                currentValue != initialValue &&
                (await showUpdateLanguageDialog(context) ?? false) &&
                context.mounted) {
              await showDialog(
                context: context,
                builder: (context) => WorkingDialog(
                  task: () => Future.wait([
                    changeCourseLanguage(
                      context.read<Database>(),
                      currentValue!.id,
                    ),

                    apiProvider.refreshCourse(),
                  ]),
                  progressMessage: TText(
                    "settings-course-language-change-progress",
                  ),
                  errorMessage: context.tr(
                    "settings-course-language-change-failed",
                  ),
                ),
              );
            }

            if (context.mounted) {
              context.pop();
            }
          },
        ),
      ],
      actionsAlignment: MainAxisAlignment.spaceBetween,
    );
  }

  Future<void> showDownloadLanguages(BuildContext context) async {
    final apiProvider = context.read<APIProvider>();
    final supportedLanguages = apiProvider.supportedLanguages
        .map((l) => l.id)
        .toSet();
    final manifest = currentManifest;

    if (manifest == null) {
      await showErrorDialog(
        context,
        context.tr("error-offline-language"),
        error: context.tr("error-offline-subtitle"),
      );
      return;
    }

    final changes = await showModalBottomSheet<Changes<ManifestLanguage>>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return SelectionDialog<ManifestLanguage>(
          items: manifest.languages..sort((a, b) => a.name.compareTo(b.name)),
          initiallySelected: manifest.languages
              .where((l) => supportedLanguages.contains(l.id))
              .toSet(),
          labelBuilder: (item) => Text(item.name),
          title: TText(
            "settings-course-language-download",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          onDone: (changes) {
            Navigator.of(context).pop(changes);
          },
        );
      },
      useRootNavigator: true,
    );

    if (changes != null) {
      if (changes.deletions.isNotEmpty && context.mounted) {
        if (changes.deletions
                .map((l) => l.id)
                .contains(apiProvider.course!.lang) &&
            context.mounted) {
          await showErrorDialog(
            context,
            context.tr("settings-course-language-download-error-current"),
            error: context.tr(
              "settings-course-language-download-error-current-subtitle",
            ),
          );
          changes.deletions.remove(
            changes.deletions.firstWhere(
              (l) => l.id == apiProvider.course!.lang,
            ),
          );
        }
      }

      if ((changes.additions.isNotEmpty || changes.deletions.isNotEmpty) &&
          context.mounted) {
        final tasks = [
          for (final language in changes.additions)
            () => apiProvider.installLanguage(language),
          for (final language in changes.deletions)
            () => apiProvider.uninstallLanguage(language.id),
        ];

        await showDialog<void>(
          context: context,
          barrierDismissible: false,
          builder: (context) => ProgressDialog(
            title: TText("settings-course-language-update-progress"),
            failedMessage: context.tr("settings-course-language-update-failed"),
            tasks: tasks,
          ),
        );
      }
    }
  }
}
