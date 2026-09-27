import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/practice_question_widgets.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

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
                        final snapshot = await apiProvider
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

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Theme(
                              data: theme,
                              child: ContentInformationWidget(
                                contentInformation: snapshot,
                              ),
                            ),
                          ),
                        );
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
          : Padding(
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
    );
  }
}

Future<void> _openSentenceUrl(String sentenceId) async {
  final uri = Uri.parse("https://tatoeba.org/sentences/show/$sentenceId");
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception("Could not launch $uri");
  }
}

class SentenceInformationEntry extends StatelessWidget {
  const SentenceInformationEntry({
    super.key,
    required this.id,
    required this.content,
    required this.author,
    this.lang,
  });

  final String id;
  final String content;
  final String author;
  final String? lang;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () => _openSentenceUrl(id),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsGeometry.symmetric(vertical: 12),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content,
                      style: Theme.of(context).textTheme.titleMedium,
                      softWrap: true,
                    ),
                    const SizedBox(height: 6),
                    Text(lang == null ? author : "$author · $lang"),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.open_in_new, size: 32),
            ],
          ),
        ),
      ),
    );
  }
}

class ContentInformationWidget extends StatelessWidget {
  const ContentInformationWidget({super.key, required this.contentInformation});

  final ContentInformationDetailed contentInformation;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("practice-content-information-header")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              for (var sentence in contentInformation.sentences)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SentenceInformationEntry(
                    id: sentence.id,
                    content: sentence.content,
                    author: sentence.author,
                  ),
                ),
              for (var translation in contentInformation.translations)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SentenceInformationEntry(
                    id: translation.id,
                    content: translation.content,
                    author: translation.author,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
