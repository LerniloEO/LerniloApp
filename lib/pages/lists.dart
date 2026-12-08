import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../database.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';

class LikedSentencesPage extends StatefulWidget {
  const LikedSentencesPage({super.key});

  @override
  State<LikedSentencesPage> createState() => _LikedSentencesPageState();
}

class _LikedSentencesPageState extends State<LikedSentencesPage> {
  Set<String> selected = {};
  bool isSelecting = false;
  late Future<List<Sentence>> _sentencesFuture;
  late List<String> _loadedSentenceIds;

  @override
  void initState() {
    super.initState();

    final apiProvider = context.read<APIProvider>();
    _loadedSentenceIds = List<String>.of(apiProvider.likedSentences);
    _sentencesFuture = apiProvider.getSentenceInformation(_loadedSentenceIds);
  }

  bool _idsEqual(List<String> ids) {
    if (ids.length != _loadedSentenceIds.length) return false;
    for (var i = 0; i < ids.length; i++) {
      if (ids[i] != _loadedSentenceIds[i]) return false;
    }
    return true;
  }

  void _toggle(String id) {
    setState(() {
      isSelecting = true;
      if (!selected.add(id)) {
        selected.remove(id);
      }
    });
  }

  void _clearSelection() {
    setState(() {
      selected.clear();
      isSelecting = false;
    });
  }

  Future<void> _deleteSelected() async {
    if (selected.isEmpty) return;

    final confirmed = await showDeleteConfirmationDialog(
      context,

      Text(
        context.plural(
          "confirm-delete-message-liked-sentences",
          selected.length,
        ),
      ),
    );

    if ((confirmed ?? false) && mounted) {
      final apiProvider = context.read<APIProvider>();

      await Future.wait([
        for (final id in selected) apiProvider.deleteLikedSentence(id),
      ]);

      await apiProvider.refreshLikedSentences();

      if (mounted) {
        _clearSelection();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.watch<APIProvider>();
    final sentences = apiProvider.likedSentences;
    if (!_idsEqual(sentences)) {
      _loadedSentenceIds = List<String>.of(sentences);
      _sentencesFuture = apiProvider.getSentenceInformation(_loadedSentenceIds);
    }

    return PopScope(
      canPop: !isSelecting,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _clearSelection();
      },
      child: Scaffold(
        appBar: isSelecting
            ? AppBar(
                leading: BackButton(onPressed: _clearSelection),
                actions: [
                  if (selected.isNotEmpty)
                    IconButton(
                      onPressed: () => _deleteSelected(),
                      icon: Icon(Icons.delete),
                    ),
                ],
              )
            : AppBar(title: TText("nav-liked-sentences")),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Loader(
            future: _sentencesFuture,
            builder: (context, sentences) => sentences.isNotEmpty
                ? ListView.builder(
                    itemCount: sentences.length,
                    itemBuilder: (context, index) {
                      final sentence = sentences[index];
                      final id = sentence.id;

                      return ListTile(
                        title: Text(sentence.content),
                        onTap: isSelecting ? () => _toggle(id) : null,
                        onLongPress: () => _toggle(id),
                        leading: isSelecting
                            ? Checkbox(
                                value: selected.contains(id),
                                onChanged: (value) => _toggle(id),
                              )
                            : null,
                      );
                    },
                  )
                : Center(child: TText("liked-sentences-empty")),
          ),
        ),
      ),
    );
  }
}
