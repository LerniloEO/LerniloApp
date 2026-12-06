import 'package:material_ui/material_ui.dart';

import '../database.dart';
import '../widgets/utils.dart';

class SentenceInformationEntry extends StatelessWidget {
  const SentenceInformationEntry({
    super.key,
    required this.id,
    required this.content,
    required this.translation,
  });

  final String id;
  final String content;
  final Sentence? translation;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 24,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: .spaceBetween,
              children: [
                Text(
                  content,
                  style: Theme.of(context).textTheme.titleMedium,
                  softWrap: true,
                ),
                if (translation != null) ...[
                  SizedBox(height: 8),
                  Text(translation!.content),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SentenceInformationWidget extends StatelessWidget {
  const SentenceInformationWidget({super.key, required this.sentences});

  final Map<Sentence, Sentence?> sentences;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("practice-used-sentences-header")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              for (var entry in sentences.entries)
                SentenceInformationEntry(
                  id: entry.key.id,
                  content: entry.key.content,
                  translation: entry.value,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
