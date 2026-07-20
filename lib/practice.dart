import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:provider/provider.dart';

class PracticeScreen extends StatefulWidget {
  final VoidCallback onFinish;

  const PracticeScreen({super.key, required this.onFinish});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  Completer<int>? _pendingAnswer;
  Completer<void>? _feedbackAcknowledgeGate;
  PracticeFeedbackMessage? _pendingFeedback;
  int? _lastHandledFeedbackQuestionId;

  bool started = false;
  bool ended = false;

  Future<int> _waitForAnswer(PracticeQuestion _) async {
    final feedbackGate = _feedbackAcknowledgeGate;

    // wait until user clicked "ok" (feedback page)
    if (feedbackGate != null && !feedbackGate.isCompleted) {
      await feedbackGate.future;
    }

    // TODO: why?
    // if (!mounted) {
    //   return Future<int>.error(
    //     StateError('Practice widget is no longer mounted.'),
    //   );
    // }

    final previousAnswer = _pendingAnswer;
    if (previousAnswer != null && !previousAnswer.isCompleted) {
      // TODO: How is this possible?
      previousAnswer.completeError(
        StateError(
          'Received a new question before answering the previous one.',
        ),
      );
    }

    final answer = Completer<int>();
    setState(() {
      _pendingAnswer = answer;
    });
    return answer.future;
  }

  void _queueFeedback(PracticeFeedbackMessage feedback) {
    // TODO: again, why?
    if (!mounted) {
      return;
    }

    final activeGate = _feedbackAcknowledgeGate;
    if (activeGate != null && !activeGate.isCompleted) {
      return;
    }

    final gate = Completer<void>();
    setState(() {
      _feedbackAcknowledgeGate = gate;
      _pendingFeedback = feedback;
    });
  }

  void _acknowledgeFeedback() {
    final gate = _feedbackAcknowledgeGate;
    if (gate == null || gate.isCompleted) {
      return;
    }

    gate.complete();
    setState(() {
      _feedbackAcknowledgeGate = null;
      _pendingFeedback = null;
    });
  }

  void _submitAnswer(int answerIndex) {
    final pendingAnswer = _pendingAnswer;
    if (pendingAnswer == null || pendingAnswer.isCompleted) {
      return;
    }

    pendingAnswer.complete(answerIndex);
  }

  Future<void> _startPractice() async {
    final apiProvider = context.read<APIProvider>();
    setState(() {
      _lastHandledFeedbackQuestionId = null;
      _pendingFeedback = null;
    });
    try {
      await apiProvider.startPracticeSession(answerForQuestion: _waitForAnswer);

      final gate = _feedbackAcknowledgeGate;
      if (gate != null && !gate.isCompleted) {
        await gate.future;
      }
    } finally {
      if (!mounted) {
        return;
      }

      /*
      TODO: since the practice is done after the last question, its
       feedback will never be shown. We need to call the setState block below
       after the last feedback was shown (and the user clicked "ok")
      */

      setState(() {
        _pendingAnswer = null;
        _feedbackAcknowledgeGate = null;
        _pendingFeedback = null;
        ended = true;
      });
    }
  }

  @override
  void dispose() {
    final pendingAnswer = _pendingAnswer;
    if (pendingAnswer != null && !pendingAnswer.isCompleted) {
      pendingAnswer.completeError(
        StateError('Practice widget was disposed while waiting for an answer.'),
      );
    }
    final feedbackGate = _feedbackAcknowledgeGate;
    if (feedbackGate != null && !feedbackGate.isCompleted) {
      feedbackGate.completeError(
        StateError(
          'Practice widget was disposed before feedback was acknowledged.',
        ),
      );
    }
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startPractice();
      started = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final questionMessage = apiProvider.currentPracticeQuestion;
    final feedback = apiProvider.lastPracticeFeedback;
    final unitDone = apiProvider.lastUnitDone;

    print("build: ${apiProvider.lastPracticeFeedback}");

    if (feedback != null &&
        feedback.questionId != _lastHandledFeedbackQuestionId) {
      _lastHandledFeedbackQuestionId = feedback.questionId;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _queueFeedback(feedback);
      });
    }

    final hasPendingAnswer =
        _pendingAnswer != null && !_pendingAnswer!.isCompleted;
    final pendingFeedback = _pendingFeedback;

    final double? progressValue =
        (questionMessage != null && questionMessage.total > 0)
        ? ((questionMessage.questionId + 1) / questionMessage.total).clamp(
            0.0,
            1.0,
          )
        : null;

    final lastQuestionDone =
        started && !apiProvider.isPracticeRunning && pendingFeedback == null;

    if (lastQuestionDone && ended) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onFinish();
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Practice"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: progressValue == null
              ? const LinearProgressIndicator()
              : LinearProgressIndicator(value: progressValue),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (pendingFeedback != null)
              Expanded(
                child: FeedbackWidget(
                  isCorrect: pendingFeedback.correct,
                  onOk: _acknowledgeFeedback,
                ),
              )
            else if (questionMessage != null) ...[
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  questionMessage.payload.question,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < questionMessage.payload.options.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: OutlinedButton(
                    onPressed: hasPendingAnswer ? () => _submitAnswer(i) : null,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          questionMessage.payload.options[i],
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              // if (_submittedAnswerIndex != null)
              //   Text('Submitted answer: ${_submittedAnswerIndex! + 1}'),
            ],
            // if (feedback != null) ...[
            //   const SizedBox(height: 8),
            //   Text(
            //     feedback.correct ? 'Last feedback: correct' : 'Last feedback: wrong',
            //   ),
            // ],
            if (unitDone != null) ...[
              const SizedBox(height: 8),
              Text(
                unitDone.courseFinished
                    ? 'Unit done. Course finished.'
                    : 'Unit done. More units remaining.',
              ),
            ],

            if (apiProvider.practiceError != null) ...[
              const SizedBox(height: 8),
              Text(
                'Error: ${apiProvider.practiceError}',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (lastQuestionDone) ...[
              Text("Last question answered"),
              if (pendingFeedback != null)
                FeedbackWidget(isCorrect: pendingFeedback.correct, onOk: () {}),
            ],
          ],
        ),
      ),
    );
  }
}

class FeedbackWidget extends StatelessWidget {
  final bool isCorrect;
  final VoidCallback onOk;

  const FeedbackWidget({
    super.key,
    required this.isCorrect,
    required this.onOk,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Text(
                isCorrect ? 'Correct!' : 'Wrong!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ),
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onOk,
              child: Text('OK', style: Theme.of(context).textTheme.bodyLarge),
            ),
          ),
        ],
      ),
    );
  }
}
