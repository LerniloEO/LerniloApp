import 'dart:async';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../provider/theme_provider.dart';

class TText extends StatelessWidget {
  final String messageId;
  final List<String>? args;
  final Map<String, String>? namedArgs;
  final String? gender;

  final TextStyle? style;
  final StrutStyle? strutStyle;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final Locale? locale;
  final bool? softWrap;
  final TextOverflow? overflow;
  final TextScaler? textScaler;
  final int? maxLines;
  final String? semanticsLabel;
  final String? semanticsIdentifier;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;

  const TText(
    this.messageId, {
    super.key,
    this.args,
    this.namedArgs,
    this.gender,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.semanticsIdentifier,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      messageId,
      style: style,
      strutStyle: strutStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      semanticsIdentifier: semanticsIdentifier,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,
    ).tr(args: args, context: context, namedArgs: namedArgs, gender: gender);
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

Future<void> showNotImplementedDialog(
  BuildContext context, {
  Widget? child,
  String? label,
}) async {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      content: NotImplementedWidget(label: label, child: child),
      actions: [
        TextButton(onPressed: () => context.pop(), child: TText("button-ok")),
      ],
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
  final bool? useAppBar;

  const ErrorScaffold({
    super.key,
    required this.message,
    this.error,
    this.retry,
    this.useAppBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: useAppBar ?? true ? AppBar(title: TText("error-title")) : null,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ErrorDisplay(message: message, error: error, retry: retry),
        ),
      ),
    );
  }
}

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}

class Loader<T> extends StatelessWidget {
  final Future<T> future;
  final Widget Function(BuildContext, T) builder;

  const Loader({super.key, required this.future, required this.builder});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError) {
          return ErrorDisplay(
            message: context.tr('error-loading-data'),
            error: snapshot.error.toString(),
          );
        } else if (!snapshot.hasData) {
          return Center(child: TText("error-no-data"));
        }
        return builder(context, snapshot.data as T);
      },
    );
  }
}

const List<Color> colors = [
  Colors.red,
  Colors.deepOrange,
  Colors.orange,
  Colors.amber,
  Colors.yellow,
  Colors.lime,
  Colors.lightGreen,
  Colors.green,
  Colors.teal,
  Colors.cyan,
  Colors.lightBlue,
  Colors.blue,
  Colors.indigo,
  Colors.deepPurple,
  Colors.purple,
  Colors.pink,
];

Color? currentUnitColorForCourse(Course? course) {
  if (course == null) {
    return null;
  }

  final index = course.units.indexWhere(
    (unit) => unit.id == course.currentUnit,
  );
  if (index < 0) {
    return null;
  }

  return colors[index % colors.length];
}

ThemeData themeFromColor(BuildContext context, Color? color) {
  final theme = Theme.of(context);

  if (color != null && context.watch<ThemeProvider>().automaticColors) {
    return theme.copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: color,
        brightness: theme.brightness,
      ),
    );
  } else {
    return theme;
  }
}

Future<bool?> _showGenericDialog(
  BuildContext context,
  Widget content,
  Widget title, {
  Widget trueChild = const TText("button-ok"),
  Widget falseChild = const TText("button-cancel"),
  bool dismissable = false,
}) async {
  return showDialog(
    context: context,
    barrierDismissible: dismissable,
    builder: (context) => AlertDialog(
      title: title,
      content: content,
      actions: [
        TextButton(onPressed: () => context.pop(false), child: falseChild),
        ElevatedButton(onPressed: () => context.pop(true), child: trueChild),
      ],
      actionsAlignment: MainAxisAlignment.spaceBetween,
    ),
  );
}

Future<bool?> showDeleteConfirmationDialog(
  BuildContext context,
  Widget? deleteMessage,
) {
  return _showGenericDialog(
    context,
    deleteMessage ?? TText("confirm-delete-message-generic"),
    const TText("confirm-delete-title"),
    trueChild: const TText("button-delete"),
    dismissable: true,
  );
}

Future<bool?> showDiscardChangesDialog(BuildContext context) {
  return _showGenericDialog(
    context,
    const TText("confirm-discard-changes-message"),
    const TText("confirm-discard-changes-title"),
    trueChild: const TText("button-discard"),
  );
}

Future<bool?> showUpdateLanguageDialog(BuildContext context) {
  return _showGenericDialog(
    context,
    const TText("confirm-change-language-message"),
    const TText("confirm-change-language-title"),
    trueChild: const TText("button-save"),
  );
}

Future<bool?> showEndPracticeDialog(BuildContext context) {
  return _showGenericDialog(
    context,
    const TText("practice-close-message"),
    const TText("practice-close-title"),
    trueChild: const TText("practice-close-stay"),
    falseChild: const TText("practice-close-close"),
    dismissable: true,
  );
}
