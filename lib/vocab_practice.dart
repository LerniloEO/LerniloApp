import 'package:flutter/material.dart';
import 'package:lernilo/provider/api_provider.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/provider/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:provider/provider.dart';

class VocabPractisePage extends StatefulWidget {
  final String listId;

  const VocabPractisePage({super.key, required this.listId});

  @override
  State<VocabPractisePage> createState() => _VocabPractisePageState();
}

class _VocabPractisePageState extends State<VocabPractisePage> {
  int _currentQuestion = 0;
  int _correctAnswers = 0;

  List<PracticeType>? _practices;
  bool _isLoading = true;
  String? _error;

  int get _totalQuestions => _practices?.length ?? 0;

  @override
  void initState() {
    super.initState();
    _loadPractices();
  }

  Future<void> _loadPractices() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final apiProvider = Provider.of<APIProvider>(context, listen: false);
      final practices = await apiProvider.getPractice(widget.listId);
      setState(() {
        _practices = practices;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _onAnswerSubmitted(Rating rating) {
    if (rating == Rating.correct) {
      // Fully correct
      _correctAnswers += 2;
    } else if (rating == Rating.partial) {
      // Partially correct - count as half
      _correctAnswers += 1;
    }

    if (_currentQuestion < _totalQuestions - 1) {
      setState(() {
        _currentQuestion++;
      });
    } else {
      // Show results
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => PractiseResultsPage(
            totalQuestions: _totalQuestions,
            correctAnswers: _correctAnswers,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: TText("vocab-practice-title")),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return ErrorScaffold(
        message: context.read<TranslationProvider>().t(
          "error-loading-practice",
        ),
        error: _error!,
        retry: _loadPractices,
      );
    }

    if (_practices == null || _practices!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: TText("vocab-practice-title")),
        body: Center(
          child: TText(
            'error-no-data',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
      );
    }

    final currentPractice = _practices![_currentQuestion];
    final progress = _currentQuestion / _totalQuestions;

    return Scaffold(
      appBar: PractiseAppBar(
        progress: progress,
        currentQuestion: _currentQuestion + 1,
        totalQuestions: _totalQuestions,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: _buildPracticeWidget(currentPractice),
        ),
      ),
    );
  }

  /// Factory method to build the appropriate practice widget based on type.
  /// To add a new practice type, add a new case here and create the widget.
  Widget _buildPracticeWidget(PracticeType practice) {
    switch (practice) {
      case MultipleChoice multipleChoice:
        return MultipleChoiceWidget(
          practice: multipleChoice,
          onAnswerSubmitted: _onAnswerSubmitted,
          isLastQuestion: _currentQuestion >= _totalQuestions - 1,
        );
      default:
        return ErrorDisplay(
          message: context.read<TranslationProvider>().t(
            "error-practice-type-unknown",
            {"type": practice.type},
          ),
        );
    }
  }
}

/// Abstract base class for practice widgets.
/// New practice type widgets should extend this interface pattern.
abstract class BasePracticeWidget extends StatefulWidget {
  final void Function(Rating rating) onAnswerSubmitted;
  final bool isLastQuestion;

  const BasePracticeWidget({
    super.key,
    required this.onAnswerSubmitted,
    required this.isLastQuestion,
  });
}

/// Widget for multiple choice practice type
class MultipleChoiceWidget extends BasePracticeWidget {
  final MultipleChoice practice;

  const MultipleChoiceWidget({
    super.key,
    required this.practice,
    required super.onAnswerSubmitted,
    required super.isLastQuestion,
  });

  @override
  State<MultipleChoiceWidget> createState() => _MultipleChoiceWidgetState();
}

class _MultipleChoiceWidgetState extends State<MultipleChoiceWidget> {
  int? _selectedAnswer;
  bool _hasAnswered = false;
  Rating? _answerRating;
  int? _correctAnswer;

  late List<String> _options;

  @override
  void initState() {
    super.initState();
    _options = widget.practice.options;
  }

  @override
  void didUpdateWidget(MultipleChoiceWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.practice != widget.practice) {
      _selectedAnswer = null;
      _hasAnswered = false;
      _answerRating = null;
      _options = widget.practice.options;
    }
  }

  Future<void> _selectAnswer(int answer) async {
    if (_hasAnswered) return;

    setState(() {
      _selectedAnswer = answer;
      _hasAnswered = true;
    });

    final apiProvider = Provider.of<APIProvider>(context, listen: false);
    final (rating, int correntAnswer as int) = await apiProvider.checkAnswer(
      answer: answer,
      practiceType: widget.practice,
    );

    setState(() {
      _answerRating = rating;
      _correctAnswer = correntAnswer;
    });
  }

  Future<void> _nextQuestion() async {
    if (_selectedAnswer == null || _answerRating == null) return;

    widget.onAnswerSubmitted(_answerRating!);
  }

  Color _getOptionColor(int option) {
    if (!_hasAnswered || _answerRating == null) return Colors.transparent;

    if (option == _selectedAnswer) {
      if (_answerRating == Rating.correct) {
        return Colors.green.withValues(alpha: 0.3);
      } else {
        return Colors.red.withValues(alpha: 0.3);
      }
    }

    if (option == _correctAnswer) {
      return Colors.green.withValues(alpha: 0.3);
    }

    return Colors.transparent;
  }

  Icon? _getOptionIcon(int option) {
    if (!_hasAnswered || _answerRating == null) return null;

    if (option == _selectedAnswer) {
      if (_answerRating == Rating.correct) {
        return Icon(Icons.check_circle, color: Colors.green, size: 28);
      } else {
        return Icon(Icons.cancel, color: Colors.red, size: 28);
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Question card
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              children: [
                TText(
                  'vocab-practice-multiple-choice-question-label',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                Text(
                  widget.practice.title,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),

        // Options
        Expanded(
          child: ListView.builder(
            itemCount: _options.length,
            itemBuilder: (context, index) {
              final optionText = _options[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Material(
                  elevation: 2,
                  borderRadius: BorderRadius.circular(12),
                  color: _getOptionColor(index),
                  child: InkWell(
                    onTap: () => _selectAnswer(index),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedAnswer == index
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              optionText,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                          if (_getOptionIcon(index) != null)
                            _getOptionIcon(index)!,
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Next button
        if (_hasAnswered)
          Padding(
            padding: const EdgeInsets.only(top: 16.0),
            child: ElevatedButton(
              onPressed: _nextQuestion,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 18),
              ),
              child: Text(
                widget.isLastQuestion
                    ? context.read<TranslationProvider>().t(
                        'vocab-practice-finish-button',
                      )
                    : context.read<TranslationProvider>().t(
                        'vocab-practice-next-question-button',
                      ),
              ),
            ),
          ),
      ],
    );
  }
}

class PractiseAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double progress;
  final int currentQuestion;
  final int totalQuestions;

  const PractiseAppBar({
    super.key,
    required this.progress,
    required this.currentQuestion,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: TText(
        "vocab-practice-progress",
        args: {"current": currentQuestion, "total": totalQuestions},
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(4.0),
        child: LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey.shade300,
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 4.0);
}

class PractiseResultsPage extends StatelessWidget {
  final int totalQuestions;
  final int correctAnswers;

  const PractiseResultsPage({
    super.key,
    required this.totalQuestions,
    required this.correctAnswers,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (correctAnswers / (totalQuestions * 2) * 100).round();
    final isPassed = percentage >= 70;

    return Scaffold(
      appBar: AppBar(title: TText("vocab-practice-results-title")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isPassed ? Icons.celebration : Icons.sentiment_neutral,
                size: 100,
                color: isPassed ? Colors.green : Colors.orange,
              ),
              const SizedBox(height: 32),
              Text(
                isPassed
                    ? context.read<TranslationProvider>().t(
                        "vocab-practice-results-passed",
                      )
                    : context.read<TranslationProvider>().t(
                        "vocab-practice-results-failed",
                      ),
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      TText(
                        "vocab-practice-results-score",
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 16),
                      // Text(
                      //   '$correctAnswers / ${totalQuestions * 2}',
                      //   style: Theme.of(context).textTheme.displayLarge
                      //       ?.copyWith(
                      //         fontWeight: FontWeight.bold,
                      //         color: Theme.of(context).primaryColor,
                      //       ),
                      // ),
                      // const SizedBox(height: 8),
                      TText(
                        "vocab-practice-results-score-percentage",
                        args: {"percentage": percentage},
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              color: isPassed ? Colors.green : Colors.orange,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: const Icon(Icons.arrow_back),
                label: TText("vocab-practice-results-back-button"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
