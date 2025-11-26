import 'package:flutter/material.dart';
import 'package:vokabeltrainerapp/navigation_service.dart';

class NotImplementedPage extends StatelessWidget {
  final String label;

  const NotImplementedPage({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(label)),
      body: Center(child: NotImplementedWidget(label: label)),
    );
  }
}

class NotImplementedWidget extends StatelessWidget {
  const NotImplementedWidget({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.block,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          '$label is not implemented yet.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}

Future<void> showNotImplementedDialog(String label) async {
  await showDialog(
    context: appNavigatorKey.currentContext!,
    builder: (_) => Dialog(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: NotImplementedWidget(label: label),
      ),
    ),
  );
}
