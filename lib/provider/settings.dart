import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

ThemeMode themeModeFromString(String mode) {
  switch (mode) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}

String themeModeToString(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.light:
      return 'light';
    case ThemeMode.dark:
      return 'dark';
    default:
      return 'system';
  }
}

class SettingsProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _autoColors = true;

  ThemeMode get themeMode => _themeMode;

  bool get automaticColors => _autoColors;

  SettingsProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();

    final themeModeString = prefs.getString("theme_mode") ?? "system";
    _themeMode = themeModeFromString(themeModeString);

    _autoColors = prefs.getBool("auto_colors") ?? true;

    notifyListeners();
  }

  Future<void> set({ThemeMode? mode, bool? automaticColors}) async {
    final prefs = await SharedPreferences.getInstance();
    if (mode != null) {
      _themeMode = mode;
      await prefs.setString("theme_mode", themeModeToString(mode));
    }

    if (automaticColors != null) {
      _autoColors = automaticColors;
      await prefs.setBool("auto_colors", automaticColors);
    }

    notifyListeners();
  }
}
