import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:settings_ui/settings_ui.dart';

import '../provider/api_provider.dart';
import '../provider/settings.dart';
import '../shared_config.dart';
import '../widgets/auth.dart';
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
              _buildAccountSettings(context),
              SettingsSection(
                title: TText("settings-about"),
                tiles: [
                  SettingsTile.navigation(
                    title: TText("settings-about-mission"),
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
        content: RadioGroup<T>(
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
        actions: [
          TextButton(
            child: TText("button-cancel"),
            onPressed: () => context.pop(),
          ),
        ],
      ),
    );
  }

  Future<T?> _showFormDialog<T>(
    BuildContext context, {
    required Widget Function(BuildContext context, VoidCallback submit)
    contentBuilder,
    required T Function() onSave,
  }) {
    final formKey = GlobalKey<FormState>();

    return showDialog<T>(
      context: context,
      builder: (context) {
        void submit() {
          if (formKey.currentState?.validate() ?? false) {
            context.pop<T>(onSave());
          }
        }

        return AlertDialog(
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                contentBuilder(context, submit),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => context.pop(),
                      child: TText("button-cancel"),
                    ),
                    ElevatedButton(
                      onPressed: submit,
                      child: TText("button-save"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<String?> _showUsernameDialog(BuildContext context, String default_) {
    final controller = TextEditingController(text: default_);

    return _showFormDialog(
      context,
      contentBuilder: (context, submit) =>
          UsernameInput(controller: controller, submit: submit, focus: true),
      onSave: () => controller.text,
    );
  }

  Future<String?> _showEmailDialog(BuildContext context, String default_) {
    final controller = TextEditingController(text: default_);

    return _showFormDialog(
      context,
      contentBuilder: (context, submit) =>
          EmailInput(controller: controller, submit: submit, focus: true),
      onSave: () => controller.text,
    );
  }

  Future<String?> _showLanguageDialog(BuildContext context, String default_) {
    final apiProvider = context.read<APIProvider>();

    String selectedLanguage = default_;

    return _showFormDialog(
      context,
      contentBuilder: (context, submit) => DropdownButtonFormField(
        decoration: InputDecoration(label: TText("settings-account-language")),
        initialValue: selectedLanguage,
        items: [
          for (var lang in apiProvider.supportedLanguages)
            DropdownMenuItem(value: lang.id, child: Text(lang.name)),
        ],
        onChanged: (value) {
          if (value == null) return;
          selectedLanguage = value;
        },
      ),
      onSave: () => selectedLanguage,
    );
  }

  Future<({String currentPassword, String newPassword})?> _showPasswordDialog(
    BuildContext context,
  ) {
    final oldPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final newPasswordConfirmController = TextEditingController();

    return _showFormDialog(
      context,
      contentBuilder: (context, submit) => Column(
        children: [
          PasswordInput(
            controller: oldPasswordController,
            hintText: context.tr("auth-password-old-label"),
            focus: true,
          ),
          PasswordInput(
            controller: newPasswordController,
            hintText: context.tr("auth-password-label"),
            isNewPassword: true,
            validator: (value) {
              if (value == oldPasswordController.text) {
                return context.tr("auth-validation-password-not-new");
              }
              return null;
            },
          ),
          PasswordInput(
            controller: newPasswordConfirmController,
            hintText: context.tr("auth-password-confirm-label"),
            isNewPassword: true,
            validator: (value) {
              if (value != newPasswordController.text) {
                return context.tr("auth-validation-passwords-no-match");
              }
              return null;
            },
            onSubmit: () => submit,
          ),
        ],
      ),
      onSave: () => (
        currentPassword: oldPasswordController.text,
        newPassword: newPasswordController.text,
      ),
    );
  }

  SettingsSection _buildAccountSettings(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();

    final user = apiProvider.user;

    return SettingsSection(
      title: TText("settings-account"),
      tiles: [
        if (user != null) ...[
          SettingsTile.navigation(
            title: TText("auth-username-label"),
            leading: Icon(Icons.person),
            value: Text(user.name),
            onPressed: (context) async {
              final newUsername = await _showUsernameDialog(context, user.name);

              if (newUsername != user.name) {
                await apiProvider.updateUser(name: newUsername);
              }
            },
          ),
          SettingsTile.navigation(
            title: TText("auth-email-label"),
            leading: Icon(Icons.email),
            value: Text(user.email),
            onPressed: (context) async {
              final newEmail = await _showEmailDialog(context, user.email);

              if (newEmail != user.email) {
                await apiProvider.updateUser(email: newEmail);
              }
            },
          ),
          SettingsTile.navigation(
            title: TText("settings-account-language"),
            leading: Icon(Icons.language),
            value: Text(apiProvider.getLanguageName(user.lang)),
            onPressed: (context) async {
              final newLanguage = await _showLanguageDialog(context, user.lang);

              if (newLanguage != user.lang) {
                await apiProvider.updateUser(lang: newLanguage);
              }
            },
          ),

          SettingsTile.navigation(
            title: TText("settings-account-change-password"),
            leading: Icon(Icons.password),
            value: Text("******"),
            onPressed: (context) async {
              final changes = await _showPasswordDialog(context);
              if (changes != null &&
                  changes.currentPassword != changes.newPassword) {
                try {
                  await apiProvider.changePassword(
                    current: changes.currentPassword,
                    newPassword: changes.newPassword,
                  );
                } on DioException {
                  if (context.mounted) {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: TText("settings-account-change-password-failed"),
                        content: TText(
                          "settings-account-change-password-failed-message",
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => context.pop(),
                            child: TText("button-dismiss"),
                          ),
                        ],
                      ),
                    );
                  }
                }
              }
            },
          ),
        ],

        SettingsTile.navigation(
          title: TText("auth-logout"),
          leading: Icon(Icons.logout),
          onPressed: (context) async {
            await apiProvider.logout();
          },
        ),
        // SettingsTile.navigation(
        //   title: TText("settings-account-export-data"),
        //   leading: Icon(Icons.download),
        //   onPressed: (context) async {},
        // ),
        SettingsTile.navigation(
          title: TText("settings-account-delete"),
          leading: Icon(Icons.delete),
          onPressed: (context) async {
            final confirm = await showDeleteConfirmationDialog(
              context,
              TText("confirm-delete-message-account"),
            );
            if (confirm != null && confirm) {
              await apiProvider.deleteAccount();
            }
          },
        ),
      ],
    );
  }
}
