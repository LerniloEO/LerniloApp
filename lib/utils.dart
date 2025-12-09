import 'package:flutter/material.dart';
import 'package:vokabeltrainerapp/navigation_service.dart';
import 'package:vokabeltrainerapp/translation_provider.dart';

class NotImplementedPage extends StatelessWidget {
  final String label;

  const NotImplementedPage({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText(label)),
      body: Center(child: NotImplementedWidget(child: TText(label))),
    );
  }
}

class NotImplementedWidget extends StatelessWidget {
  const NotImplementedWidget({super.key, this.child, this.label})
    : assert(
        child != null || label != null,
        'Either child or label must be provided.',
      ),
      assert(
        !(child != null && label != null),
        'Provide only one of child or label.',
      );

  final Widget? child;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final Widget content =
        child ??
        Text(
          label!,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.block,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 12),
        content,
      ],
    );
  }
}

Future<void> showNotImplementedDialog({Widget? child, String? label}) async {
  await showDialog(
    context: appNavigatorKey.currentContext!,
    builder: (_) => Dialog(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: NotImplementedWidget(label: label, child: child),
      ),
    ),
  );
}
