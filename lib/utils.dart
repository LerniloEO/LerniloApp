import 'package:flutter/material.dart';
import 'package:lernilo/shared_config.dart';
import 'package:lernilo/translation_provider.dart';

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

class ErrorDisplay extends StatelessWidget {
  final String message;
  final String? error;
  final Function()? retry;

  const ErrorDisplay({
    super.key,
    required this.message,
    this.error,
    this.retry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 64, color: Colors.red),
        const SizedBox(height: 16),
        Text(
          message,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        if (error != null)
          Text(
            error!,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 24),
        if (retry != null)
          ElevatedButton(onPressed: retry, child: TText("error-retry-button")),
      ],
    );
  }
}

class ErrorScaffold extends StatelessWidget {
  final String message;
  final String? error;
  final Function()? retry;

  const ErrorScaffold({
    super.key,
    required this.message,
    this.error,
    this.retry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("error-title")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ErrorDisplay(message: message, error: error, retry: retry),
        ),
      ),
    );
  }
}
