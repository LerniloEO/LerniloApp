import 'package:flutter/material.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/shared_config.dart';
import 'package:provider/provider.dart';

class DebugPage extends StatelessWidget {
  const DebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Debug")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("You are connected to $baseUrl"),
            SizedBox(height: 100),
            ElevatedButton(
              onPressed: () async {
                await context.read<APIProvider>().logout();
              },
              child: Text("Logout"),
            ),
            SizedBox(height: 20),
            Consumer<APIProvider>(
              builder: (_, apiProvider, _) {
                return Column(
                  children: [
                    for (var lang in apiProvider.supportedLanguages)
                      Text("${lang.name} (${lang.id})"),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
