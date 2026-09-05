import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:provider/provider.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  Completer<int> _answerCompleter = Completer<int>();

  int? markedOption;
  int? correctOption;
  bool? currentAnswerCorrect;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startPractice();
    });
  }

  void _startPractice() {
    final apiProvider = context.read<APIProvider>();
    apiProvider.startPracticeSession(
      answerForQuestion: (question) async {
        return await _answerCompleter.future;
      },
      onFeedback: _showFeedback,
    );
  }

  Future<void> _showFeedback(PracticeFeedbackMessage feedback) async {
    setState(() {
      currentAnswerCorrect = feedback.correct;
      correctOption = feedback.correctAnswer as int;
    });
    await showModalBottomSheet(
      enableDrag: false,
      context: context,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  feedback.correct
                      ? Icon(Icons.check, color: Colors.green, size: 64)
                      : Icon(Icons.close, color: Colors.red, size: 64),
                  const SizedBox(width: 16),
                  TText(
                    feedback.correct
                        ? "practice-feedback-correct"
                        : "practice-feedback-wrong",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Spacer(),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: TText("practice-feedback-continue"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    setState(() {
      markedOption = null;
      currentAnswerCorrect = null;
      correctOption = null;
    });
    if (!mounted) return;
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final currentQuestion = apiProvider.currentPracticeQuestion;

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!apiProvider.isPracticeRunning && context.mounted) {
        Navigator.pop(context);
      }
    });

    final double? progressValue =
        (currentQuestion != null && currentQuestion.total > 0)
        ? ((currentQuestion.questionId) / currentQuestion.total).clamp(0.0, 1.0)
        : null;

    return Scaffold(
      appBar: AppBar(
        title: TText("nav-practice"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: progressValue),
        ),
      ),
      body: apiProvider.practiceError != null
          ? ErrorDisplay(
              message: context.read<TranslationProvider>().t('error-generic'),
            )
          : Padding(
              padding: EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (currentQuestion != null) ...[
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          currentQuestion.payload.question,
                          style: Theme.of(context).textTheme.headlineMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 36),
                      for (
                        var i = 0;
                        i < currentQuestion.payload.options.length;
                        i++
                      )
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(24),
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                markedOption = i;
                              });
                              _answerCompleter.complete(i);
                              _answerCompleter = Completer<int>();
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  currentQuestion.payload.options[i],
                                  style: Theme.of(context).textTheme.bodyLarge
                                      ?.copyWith(
                                        color:
                                            markedOption == i &&
                                                currentAnswerCorrect != null
                                            ? currentAnswerCorrect!
                                                  ? Colors.green
                                                  : Colors.red
                                            : correctOption == i
                                            ? Colors.green
                                            : Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                      ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
