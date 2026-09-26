import 'package:flutter/material.dart';
import 'package:lernilo/practice.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:provider/provider.dart';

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
                      args: {"server": apiProvider.baseUrl},
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        final snapshot = await apiProvider
                            .getContentInformation(
                              ["2290459", "1343057"],
                              ["13832829", "13854624"],
                            );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ContentInformationWidget(
                              contentInformation: snapshot,
                            ),
                          ),
                        );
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
