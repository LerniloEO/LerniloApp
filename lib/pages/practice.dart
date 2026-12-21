import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/practice.dart';
import '../provider/api_provider.dart';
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

    await showModalBottomSheet(
      enableDrag: false,
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: FeedbackWidget(
          feedback: feedback,
          currentQuestion: currentQuestion,
        ),
      ),
    );
    setState(() {
      userAnswer = null;
      currentAnswerCorrect = null;
      correctOption = null;
    });
  }

  void _answerSelected(dynamic answer) {
    setState(() {
      userAnswer = answer;
    });
    _answerCompleter.complete(answer);
    _answerCompleter = Completer<dynamic>();
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final currentQuestion = apiProvider.currentPracticeQuestion;
    final finishMessage = apiProvider.finishMessage;

    final double? progressValue =
        (currentQuestion != null && currentQuestion.total > 0)
        ? ((currentQuestion.questionId) / (currentQuestion.total - 1)).clamp(
            0.0,
            1.0,
          )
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
          ? Center(
              child: Column(
                mainAxisSize: .min,
                children: [
                  ErrorDisplay(message: context.tr("error-generic")),
                  TextButton(
                    onPressed: () => _answerSelected(null),
                    child: TText("button-next"),
                  ),
                ],
              ),
            )
          : PopScope(
              canPop: false,
              onPopInvokedWithResult: ((didPop, result) async {
                if (didPop) return;

                final stay = await showEndPracticeDialog(context) ?? true;

                if (!stay && context.mounted) {
                  if (finishMessage?.unitDone ?? false) {
                    await apiProvider.refreshCourse();
                  }
                  if (context.mounted) {
                    context.pop();
                  }
                }
              }),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: finishMessage != null
                      ? FinishWidget(
                          finishMessage: finishMessage,
                          onFinish: () async {
                            if (finishMessage.unitDone) {
                              await apiProvider.refreshCourse();
                            }
                            if (context.mounted) {
                              context.pop();
                            }
                          },
                        )
                      : SingleChildScrollView(
                          child: Column(
                            children: [
                              if (currentQuestion != null) ...[
                                const SizedBox(height: 16),
                                PracticeQuestionWidget(
                                  question: currentQuestion.payload,
                                  userAnswer: userAnswer,
                                  correctAnswer: correctOption,
                                  currentAnswerCorrect: currentAnswerCorrect,
                                  onAnswerSelected: _answerSelected,
                                ),
                              ],
                            ],
                          ),
                        ),
                ),
              ),
            ),
    );
  }
}
