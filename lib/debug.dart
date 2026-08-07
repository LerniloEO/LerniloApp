import 'package:flutter/material.dart';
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
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TText("debug-server", args: {"server": apiProvider.baseUrl}),
                SizedBox(height: 20),
                for (var lang in apiProvider.supportedLanguages)
                  Text("${lang.name} (${lang.id})"),
              ],
            );
          },
        ),
      ),
    );
  }
}
