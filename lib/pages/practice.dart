import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/practice.dart';
import '../models/router.dart';
import '../provider/api_provider.dart';
import '../provider/translation_provider.dart';
import '../widgets/practice.dart';
import '../widgets/utils.dart';

class PracticePage extends StatefulWidget {
  const PracticePage({super.key});

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  Completer<dynamic> _answerCompleter = Completer<dynamic>();

  dynamic userAnswer;
  dynamic correctOption;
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
      correctOption = feedback.correctAnswer;
    });

    final apiProvider = context.read<APIProvider>();
    final currentQuestion = apiProvider.currentPracticeQuestion;
    final translationProvider = context.read<TranslationProvider>();
    final theme = Theme.of(context);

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
                  if (currentQuestion != null)
                    IconButton(
                      onPressed: () async {
                        final contentInformation = await apiProvider
                            .getContentInformation(
                              currentQuestion
                                  .payload
                                  .contentInformation
                                  .sentenceIds,
                              currentQuestion
                                  .payload
                                  .contentInformation
                                  .translationIds,
                            );

                        if (context.mounted) {
                          context.push(
                            "/content-information",
                            extra: ContentInformationRouterArguments(
                              contentInformation: contentInformation,
                              color: theme.colorScheme.primary,
                            ),
                          );
                        }
                      },
                      icon: Icon(Icons.info_outline),
                      tooltip: translationProvider.t(
                        "practice-content-information-header",
                      ),
                    ),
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
      userAnswer = null;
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
          : PopScope(
              canPop: false,
              onPopInvokedWithResult: ((didPop, result) async {
                if (didPop) return;

                final shouldPop = await showEndPracticeDialog(context) ?? false;

                if (shouldPop && context.mounted) {
                  context.pop();
                }
              }),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      if (currentQuestion != null) ...[
                        const SizedBox(height: 16),
                        PracticeQuestionWidget(
                          question: currentQuestion.payload,
                          userAnswer: userAnswer,
                          correctAnswer: correctOption,
                          currentAnswerCorrect: currentAnswerCorrect,
                          onAnswerSelected: (answerIndex) {
                            setState(() {
                              userAnswer = answerIndex;
                            });
                            _answerCompleter.complete(answerIndex);
                            _answerCompleter = Completer<dynamic>();
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
