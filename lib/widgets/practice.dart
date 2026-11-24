import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/course.dart';
import '../models/practice.dart';
import '../models/router.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';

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
              if (currentQuestion != null) ...[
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
                          builder: (context) => SafeArea(
                            child: SaveSentenceWidget(sentences: sentences),
                          ),
                        );
                      }
                    }
                  },
                  icon: Icon(Icons.favorite_outline),
                ),
                IconButton(
                  onPressed: () async {
                    final sentences = await apiProvider.getSentenceInformation(
                      currentQuestion!.payload.usedSentences,
                    );

                    if (context.mounted) {
                      context.push(
                        "/used-sentences",
                        extra: SentenceInformationRouterArguments(
                          sentences: sentences,
                        ),
                      );
                    }
                  },
                  icon: Icon(Icons.info_outline),
                  tooltip: context.tr("practice-used-sentences-header"),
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

class SaveSentenceWidget extends StatefulWidget {
  final List<Sentence> sentences;

  const SaveSentenceWidget({super.key, required this.sentences});

  @override
  State<SaveSentenceWidget> createState() => _SaveSentenceWidgetState();
}

class _SaveSentenceWidgetState extends State<SaveSentenceWidget> {
  final Set<int> selected = {};

  final Set<int> initiallySelected = {};

  @override
  void initState() {
    super.initState();

    final apiProvider = context.read<APIProvider>();
    for (var i = 0; i < widget.sentences.length; i++) {
      if (apiProvider.likedSentences.contains(widget.sentences[i].id)) {
        selected.add(i);
        initiallySelected.add(i);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          mainAxisSize: .min,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TText(
                "practice-feedback-favorites",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: widget.sentences.length,
                itemBuilder: (context, index) {
                  return CheckboxListTile(
                    value: selected.contains(index),
                    title: Text(widget.sentences[index].content),
                    onChanged: (value) {
                      setState(() {
                        if (value ?? false) {
                          selected.add(index);
                        } else {
                          selected.remove(index);
                        }
                      });
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: TText("button-cancel"),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      final apiProvider = context.read<APIProvider>();

                      await Future.wait([
                        for (final index in selected.difference(
                          initiallySelected,
                        ))
                          apiProvider.addLikedSentence(
                            widget.sentences[index].id,
                          ),
                        for (final index in initiallySelected.difference(
                          selected,
                        ))
                          apiProvider.deleteLikedSentence(
                            widget.sentences[index].id,
                          ),
                      ]);

                      if (selected.isNotEmpty || initiallySelected.isNotEmpty) {
                        await apiProvider.refreshLikedSentences();
                      }

                      if (context.mounted) {
                        context.pop();
                      }
                    },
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
