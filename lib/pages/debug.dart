import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/router.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';

class DebugPage extends StatelessWidget {
  const DebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("nav-debug")),
      body: Center(
        child: Consumer<APIProvider>(
          builder: (_, apiProvider, _) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TText(
                      "debug-server",
                      namedArgs: {"server": apiProvider.baseUrl},
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        final contentInformation = await apiProvider
                            .getContentInformation(
                              ["2290459", "1343057"],
                              ["13832829", "13854624"],
                            );
                        if (context.mounted) {
                          context.push(
                            "/content-information",
                            extra: ContentInformationRouterArguments(
                              contentInformation: contentInformation,
                            ),
                          );
                        }
                      },
                      child: Text("Test sentence information widget"),
                    ),
                    SizedBox(height: 20),
                    for (var lang in apiProvider.supportedLanguages)
                      Text("${lang.name} (${lang.id})"),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
