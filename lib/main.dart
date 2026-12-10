import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'database.dart';
import 'provider/api_provider.dart';
import 'provider/settings.dart';
import 'shared_config.dart';
import 'src/rust/frb_generated.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  await RustLib.init();

  final database = Database();

  registerLicenses(database);

  await getCurrentVersionManifest();

  await loadLocales();

  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales.keys.toList(),
      path: 'assets/i18n',
      fallbackLocale: defaultLocale,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (context) => APIProvider(database: database),
          ),
          ChangeNotifierProvider(create: (context) => SettingsProvider()),
          Provider(
            create: (context) => database,
            dispose: (context, database) => database.close(),
          ),
        ],
        child: App(),
      ),
    ),
  );

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
}

void registerLicenses(Database database) {
  LicenseRegistry.addLicense(() async* {
    final licences = await database.select(database.licenses).get();

    for (final license in licences) {
      yield LicenseEntryWithLineBreaks([license.use], license.licenseText);
    }
  });
}
