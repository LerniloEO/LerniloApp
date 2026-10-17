import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/course.dart';
import '../provider/translation_provider.dart';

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
