import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'utils.dart';

typedef Changes<T> = ({Set<T> additions, Set<T> deletions});

class SelectionDialog<T> extends StatefulWidget {
  final List<T> items;
  final Set<T> initiallySelected;

  final Widget Function(T item) labelBuilder;
  final Widget? Function(T item)? subLabelBuilder;

  final Widget? title;
  final FutureOr<void> Function(Changes<T> changes)? onDone;

  const SelectionDialog({
    super.key,
    required this.items,
    required this.initiallySelected,
    required this.labelBuilder,
    this.subLabelBuilder,
    this.title,
    this.onDone,
  });

  @override
  State<SelectionDialog<T>> createState() => _SelectionDialogState<T>();
}

class _SelectionDialogState<T> extends State<SelectionDialog<T>> {
  final Set<T> selected = {};

  @override
  void initState() {
    super.initState();

    for (final item in widget.initiallySelected) {
      selected.add(item);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Column(
          mainAxisSize: .min,
          children: [
            if (widget.title != null)
              Padding(
                padding: const EdgeInsetsGeometry.all(8),
                child: widget.title,
              ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  return CheckboxListTile(
                    title: widget.labelBuilder(item),
                    subtitle: widget.subLabelBuilder?.call(item),
                    value: selected.contains(item),
                    onChanged: (value) => setState(() {
                      if (value ?? false) {
                        selected.add(item);
                      } else {
                        selected.remove(item);
                      }
                    }),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.pop(),
                    child: TText("button-cancel"),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed:
                        widget.onDone != null &&
                            (selected
                                    .difference(widget.initiallySelected)
                                    .isNotEmpty ||
                                widget.initiallySelected
                                    .difference(selected)
                                    .isNotEmpty)
                        ? () async {
                            await widget.onDone?.call((
                              additions: selected.difference(
                                widget.initiallySelected,
                              ),
                              deletions: widget.initiallySelected.difference(
                                selected,
                              ),
                            ));
                          }
                        : null,
                    child: TText("button-ok"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ProgressWidget extends StatefulWidget {
  final List<Stream<int> Function()> tasks;
  final VoidCallback? onComplete;
  final ValueChanged<Object>? onError;

  const ProgressWidget({
    super.key,
    required this.tasks,
    this.onComplete,
    this.onError,
  });

  @override
  State<ProgressWidget> createState() => _ProgressWidgetState();
}

class _ProgressWidgetState extends State<ProgressWidget> {
  int currentIndex = 0;
  int progress = 0;
  bool complete = false;
  bool started = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!started) {
        started = true;
        _run();
      }
    });
  }

  Future<void> _run() async {
    try {
      for (var index = 0; index < widget.tasks.length; index++) {
        if (!mounted) return;

        setState(() {
          currentIndex = index;
          progress = 0;
        });

        await for (final update in widget.tasks[index]()) {
          if (mounted) {
            setState(() => progress = update);
          }
        }
      }

      if (mounted) {
        setState(() => complete = true);
        widget.onComplete?.call();
      }
    } catch (exception) {
      if (mounted) {
        widget.onError?.call(exception);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentProgress = complete ? 1.0 : (progress / 100).clamp(0.0, 1.0);
    final progressText = complete
        ? "${widget.tasks.length}/${widget.tasks.length}"
        : "${currentIndex + 1}/${widget.tasks.length}";

    return Row(
      children: [
        if (widget.tasks.length != 1) ...[
          Text(progressText),
          const SizedBox(width: 8),
        ],
        Expanded(child: LinearProgressIndicator(value: currentProgress)),
      ],
    );
  }
}

class ProgressDialog extends StatefulWidget {
  final Widget title;
  final String failedMessage;
  final List<Stream<int> Function()> tasks;

  const ProgressDialog({
    super.key,
    required this.title,
    required this.failedMessage,
    required this.tasks,
  });

  @override
  State<ProgressDialog> createState() => _ProgressDialogState();
}

class _ProgressDialogState extends State<ProgressDialog> {
  Object? error;

  void _onComplete() {
    if (!mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: error != null,
      child: AlertDialog(
        title: widget.title,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (error != null)
              ErrorDisplay(
                message: widget.failedMessage,
                error: error.toString(),
              )
            else
              ProgressWidget(
                tasks: widget.tasks,
                onComplete: _onComplete,
                onError: (exception) {
                  if (mounted) setState(() => error = exception);
                },
              ),
          ],
        ),
        actions: [
          if (error != null)
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: TText("button-ok"),
            ),
        ],
      ),
    );
  }
}

class WorkingDialog extends StatefulWidget {
  const WorkingDialog({
    super.key,
    required this.task,
    required this.progressMessage,
    this.errorMessage,
  });

  final Future<void> Function() task;

  final Widget progressMessage;
  final String? errorMessage;

  @override
  State<WorkingDialog> createState() => _WorkingDialogState();
}

class _WorkingDialogState extends State<WorkingDialog> {
  bool started = false;
  Object? error;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !started) {
        started = true;
        _run();
      }
    });
  }

  Future<void> _run() async {
    try {
      await widget.task();

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.pop();
        }
      });
    } catch (exception) {
      if (mounted) {
        setState(() {
          error = exception;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: AlertDialog(
        content: Column(
          mainAxisSize: .min,
          mainAxisAlignment: .center,
          children: [
            if (error != null) ...[
              ErrorDisplay(
                message: widget.errorMessage ?? context.tr("error-generic"),
              ),
            ] else if (started) ...[
              widget.progressMessage,
            ],
          ],
        ),
      ),
    );
  }
}
