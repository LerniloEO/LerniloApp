import 'package:flutter/material.dart';
import 'package:lernilo/models.dart';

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
          // contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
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
