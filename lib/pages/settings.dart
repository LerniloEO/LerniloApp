import 'package:flutter_settings_ui/flutter_settings_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../provider/api_provider.dart';
import '../provider/theme_provider.dart';
import '../provider/translation_provider.dart';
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
                    value: Consumer<ThemeProvider>(
                      builder: (_, themeProvider, _) =>
                          getThemeLabel(themeProvider.themeMode),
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
              _buildAccountSettings(context),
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
    final themeProvider = context.read<ThemeProvider>();
    final currentTheme = themeProvider.themeMode;

    final theme = await showPicker(
      context: context,
      values: ThemeMode.values,
      currentValue: currentTheme,
      labelBuilder: getThemeLabel,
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
    Widget? title,
  }) {
    return showDialog<T>(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.only(top: 16),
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

  Future<({String username, String email, String lang})?> showAccountDialog({
    required BuildContext context,
    required String username,
    required String email,
    required String lang,
  }) async {
    final formKey = GlobalKey<FormState>();

    final TextEditingController usernameController = TextEditingController(
      text: username,
    );
    final TextEditingController emailController = TextEditingController(
      text: email,
    );
    String selectedLanguage = lang;

    void submit(BuildContext context) async {
      if (formKey.currentState!.validate()) {
        context.pop((
          username: usernameController.text,
          email: emailController.text,
          lang: selectedLanguage,
        ));
      }
    }

    return showDialog<({String username, String email, String lang})>(
      context: context,
      builder: (context) => AlertDialog(
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmailInput(controller: emailController),
              TextFormField(
                decoration: InputDecoration(
                  labelText: context.watch<TranslationProvider>().t(
                    "auth-username-label",
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return context.read<TranslationProvider>().t(
                      "auth-validation-username-required",
                    );
                  }
                  if (value.length > 255) {
                    return context.read<TranslationProvider>().t(
                      "auth-validation-username-too-long",
                      {"maxChars": "255"},
                    );
                  }
                  return null;
                },
                autovalidateMode: AutovalidateMode.onUserInteraction,
                keyboardType: TextInputType.name,
                controller: usernameController,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => submit(context),
              ),

              Consumer<APIProvider>(
                builder: (_, apiProvider, _) => DropdownButtonFormField<String>(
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
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: TText("button-cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () => submit(context),
                    child: TText("button-save"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<({String currentPassword, String newPassword})?> showPasswordDialog({
    required BuildContext context,
  }) {
    final formKey = GlobalKey<FormState>();

    TextEditingController oldPasswordController = TextEditingController();
    TextEditingController newPasswordController = TextEditingController();
    TextEditingController newPasswordConfirmController =
        TextEditingController();

    void submit(BuildContext context) {
      if (formKey.currentState!.validate()) {
        context.pop((
          currentPassword: oldPasswordController.text,
          newPassword: newPasswordController.text,
        ));
      }
    }

    final translationProvider = context.read<TranslationProvider>();

    return showDialog<({String currentPassword, String newPassword})>(
      context: context,
      builder: (context) => AlertDialog(
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PasswordInput(
                controller: oldPasswordController,
                hintText: translationProvider.t("auth-password-old-label"),
              ),
              PasswordInput(
                controller: newPasswordController,
                hintText: translationProvider.t("auth-password-label"),
                isNewPassword: true,
              ),
              PasswordInput(
                controller: newPasswordConfirmController,
                hintText: translationProvider.t("auth-password-confirm-label"),
                isNewPassword: true,
                validator: (value) {
                  if (value != newPasswordController.text) {
                    return context.read<TranslationProvider>().t(
                      "auth-validation-passwords-no-match",
                    );
                  }
                  return null;
                },
                onSubmit: () => submit(context),
              ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: TText("button-cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () => submit(context),
                    child: TText("button-save"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleAccountUpdate(BuildContext context) async {
    final apiProvider = context.read<APIProvider>();

    final changes = await showAccountDialog(
      context: context,
      username: apiProvider.user!.name,
      email: apiProvider.user!.email,
      lang: apiProvider.user!.lang,
    );

    bool? changeLanguage;
    if (changes != null &&
        changes.lang != apiProvider.user!.lang &&
        context.mounted) {
      changeLanguage = await showUpdateLanguageDialog(context);
    }
    changeLanguage = changeLanguage == true;

    if (changes != null &&
        (changes.username != apiProvider.user!.name ||
            changes.email != apiProvider.user!.email ||
            changes.lang != apiProvider.user!.lang)) {
      await apiProvider.updateUser(
        name: changes.username == apiProvider.user!.name
            ? null
            : changes.username,
        email: changes.email == apiProvider.user!.email ? null : changes.email,
        lang: changes.lang != apiProvider.user!.lang && changeLanguage
            ? changes.lang
            : null,
      );
    }
  }

  SettingsSection _buildAccountSettings(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final translationProvider = context.watch<TranslationProvider>();

    final user = apiProvider.user;

    return SettingsSection(
      title: TText("settings-account"),
      tiles: [
        if (user != null)
          SettingsTile.navigation(
            title: Text(user.name),
            leading: Icon(Icons.person),
            trailing: Icon(Icons.arrow_forward_ios),
            value: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(user.email)],
            ),
            onPressed: _handleAccountUpdate,
          ),
        SettingsTile.navigation(
          title: TText("settings-account-change-password"),
          leading: Icon(Icons.lock),
          onPressed: (context) async {
            final changes = await showPasswordDialog(context: context);
            if (changes != null &&
                changes.currentPassword != changes.newPassword) {
              await apiProvider.changePassword(
                current: changes.currentPassword,
                newPassword: changes.newPassword,
              );
            }
          },
        ),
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
              translationProvider.t("settings-account-delete-confirm-subject"),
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
