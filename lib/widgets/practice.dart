import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../database.dart';
import '../models/practice.dart';
import '../models/practice_questions.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';
import 'operations.dart';

class PracticeQuestionWidget extends StatelessWidget {
  const PracticeQuestionWidget({
    super.key,
    required this.question,
    required this.userAnswer,
    required this.correctAnswer,
    required this.currentAnswerCorrect,
    this.onAnswerSelected,
  });

  final PracticeQuestion question;
  final dynamic userAnswer;
  final dynamic correctAnswer;
  final bool? currentAnswerCorrect;
  final void Function(dynamic)? onAnswerSelected;

  @override
  Widget build(BuildContext context) {
    return switch (question) {
      PracticeMultipleChoiceQuestion(:final question, :final options) =>
        _buildMultipleChoice(context, question, options),
      PracticeWordMissingQuestion(
        :final question,
        :final parts,
        :final capitalized,
      ) =>
        _buildWordMissing(context, question, parts, capitalized),
      PracticeWordAssignQuestion(:final question, :final options) =>
        _buildWordAssign(context, question, options),
      PracticeEmptyQuestion() => _buildEmpty(context),
    };
  }

  Widget _buildQuestionHeader(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: Theme.of(context).textTheme.headlineMedium,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          ErrorDisplay(message: context.tr("error-building-question")),
          TextButton(
            onPressed: () => onAnswerSelected?.call(null),
            child: TText("button-next"),
          ),
        ],
      ),
    );
  }

  Widget _buildMultipleChoice(
    BuildContext context,
    String questionText,
    List<String> options,
  ) {
    return Column(
      children: [
        _buildQuestionHeader(questionText, context),
        const SizedBox(height: 36),
        for (var i = 0; i < options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(24),
                ),
              ),
              onPressed: () => onAnswerSelected?.call(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    options[i],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: userAnswer == i && currentAnswerCorrect != null
                          ? currentAnswerCorrect!
                                ? Colors.green
                                : Colors.red
                          : correctAnswer == i
                          ? Colors.green
                          : Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildWordMissing(
    BuildContext context,
    String questionText,
    List<String> parts,
    bool capitalize,
  ) {
    final textStyle = Theme.of(
      context,
    ).textTheme.bodyLarge?.copyWith(fontSize: 20);

    return Align(
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildQuestionHeader(questionText, context),
          const SizedBox(height: 36),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: parts[0], style: textStyle),
                if (currentAnswerCorrect == false) ...[
                  TextSpan(
                    text: userAnswer,
                    style: textStyle?.copyWith(
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Colors.red,
                      color: Colors.red,
                    ),
                  ),
                  WidgetSpan(child: SizedBox(width: 4)),
                ],

                if (userAnswer == null)
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: FillInText(
                      onSubmit: onAnswerSelected,
                      textStyle: textStyle,
                      capitalize: capitalize,
                    ),
                  ),
                TextSpan(
                  text: correctAnswer,
                  style: textStyle?.copyWith(color: Colors.green),
                ),
                TextSpan(text: parts[1], style: textStyle),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildWordAssign(
    BuildContext context,
    String question,
    List<String> options,
  ) {
    return Column(
      crossAxisAlignment: .center,
      children: [
        _buildQuestionHeader(question, context),
        const SizedBox(height: 36),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var index = 0; index < options.length; index++)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  height: 72,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    onPressed: () => onAnswerSelected?.call(index),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        options[index],
                        maxLines: 1,
                        softWrap: false,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color:
                              userAnswer == index &&
                                  currentAnswerCorrect != null
                              ? currentAnswerCorrect!
                                    ? Colors.green
                                    : Colors.red
                              : correctAnswer == index
                              ? Colors.green
                              : Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class FillInText extends StatefulWidget {
  const FillInText({super.key, this.onSubmit, this.textStyle, this.capitalize});

  final Function(String)? onSubmit;
  final TextStyle? textStyle;
  final bool? capitalize;

  @override
  State<FillInText> createState() => _FillInTextState();
}

class _FillInTextState extends State<FillInText> {
  final TextEditingController _controller = TextEditingController();
  double width = 40;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_updateWidth);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateWidth() {
    final text = _controller.text.isEmpty ? "" : _controller.text;

    final painter = TextPainter(
      text: TextSpan(text: text, style: widget.textStyle),
      textDirection: TextDirection.ltr,
    )..layout();

    setState(() {
      width = (painter.width + 20).clamp(60, 200);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: TextField(
        controller: _controller,
        onEditingComplete: () => widget.onSubmit?.call(_controller.text),
        textAlign: TextAlign.start,
        decoration: const InputDecoration(
          isDense: true,
          border: UnderlineInputBorder(),
          contentPadding: EdgeInsets.all(0),
        ),
        autofocus: true,
        keyboardType: TextInputType.text,
        textCapitalization: widget.capitalize == true
            ? TextCapitalization.sentences
            : TextCapitalization.none,
        style: widget.textStyle,
      ),
    );
  }
}

class FeedbackWidget extends StatelessWidget {
  const FeedbackWidget({
    super.key,
    required this.feedback,
    this.currentQuestion,
  });

  final PracticeFeedbackMessage feedback;
  final PracticeQuestionMessage? currentQuestion;

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.read<APIProvider>();

    return Padding(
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
              if (currentQuestion != null &&
                  currentQuestion!.payload.usedSentences.isNotEmpty) ...[
                IconButton(
                  onPressed: () async {
                    final content = currentQuestion!.payload.usedSentences;
                    if (content.length == 1) {
                      await apiProvider.addLikedSentence(content[0]);
                    } else {
                      final sentences = await apiProvider
                          .getSentenceInformation(content);

                      if (context.mounted) {
                        await showModalBottomSheet(
                          enableDrag: false,
                          context: context,
                          builder: (context) =>
                              SaveSentenceWidget(sentences: sentences),
                        );
                      }
                    }
                  },
                  icon: Icon(Icons.favorite_outline),
                  tooltip: context.tr("practice-feedback-favorites"),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              autofocus: true,
              onPressed: () {
                context.pop();
              },
              child: TText("practice-feedback-continue"),
            ),
          ),
        ],
      ),
    );
  }
}

class FinishWidget extends StatelessWidget {
  const FinishWidget({
    super.key,
    required this.finishMessage,
    required this.onFinish,
  });

  final PracticeFinishMessage finishMessage;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      child: Column(
        children: [
          const SizedBox(height: 36),
          Icon(
            Icons.sentiment_very_satisfied,
            color: theme.colorScheme.primary,
            size: 160,
          ),
          const SizedBox(height: 36),
          TText(
            "practice-done-message",
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.primary,
            ),
          ),
          if (finishMessage.unitDone || finishMessage.courseFinished) ...[
            Spacer(),
            if (finishMessage.unitDone)
              TText(
                "practice-done-unit-done",
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            SizedBox(height: 24),
            if (finishMessage.courseFinished)
              TText(
                "practice-done-course-finished",
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
          ],
          Spacer(),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onFinish,
              child: TText("practice-done-finish"),
            ),
          ),
        ],
      ),
    );
  }
}

class SaveSentenceWidget extends StatelessWidget {
  final List<Sentence> sentences;

  const SaveSentenceWidget({super.key, required this.sentences});

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.read<APIProvider>();

    return SelectionDialog<Sentence>(
      items: sentences,
      initiallySelected: sentences
          .where((s) => apiProvider.likedSentences.contains(s.id))
          .toSet(),
      labelBuilder: (item) => Text(item.content),
      title: TText(
        "practice-feedback-favorites",
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      onDone: (changes) async {
        await Future.wait([
          for (final added in changes.additions)
            apiProvider.addLikedSentence(added.id),
          for (final deleted in changes.deletions)
            apiProvider.deleteLikedSentence(deleted.id),
        ]);

        if (changes.additions.isNotEmpty || changes.deletions.isNotEmpty) {
          await apiProvider.refreshLikedSentences();
        }

        if (context.mounted) {
          context.pop();
        }
      },
    );
  }
}
