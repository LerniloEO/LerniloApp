import 'package:flutter/material.dart';
import 'package:lernilo/api_provider.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:lernilo/vocab_practice.dart';
import 'package:provider/provider.dart';

class VocabListsView extends StatefulWidget {
  const VocabListsView({super.key});

  @override
  State<VocabListsView> createState() => _VocabListsViewState();
}

class _VocabListsViewState extends State<VocabListsView> {
  late Future<({int count, List<VocabList> lists})> _future;

  @override
  @override
  void initState() {
    super.initState();
    _future = context.read<APIProvider>().getVocabLists();
  }

  void _refresh() {
    setState(() {
      _future = context.read<APIProvider>().getVocabLists();
    });
  }

  Future<({String name, int count})> getVocabListNameAndVocabCount(
    BuildContext context,
    VocabList vocabList,
  ) async {
    final apiProvider = context.read<APIProvider>();
    final vocabs = await apiProvider.getVocabs(limit: 0, listId: vocabList.id);
    return (name: vocabList.name, count: vocabs.count);
  }

  Widget buildItem(BuildContext context, VocabList vocabList) {
    return FutureBuilder(
      future: getVocabListNameAndVocabCount(context, vocabList),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError) {
          return ErrorDisplay(
            message: context.read<TranslationProvider>().t(
              'error-loading-vocab-list-details',
            ),
            error: snapshot.error.toString(),
          );
        } else if (snapshot.hasData) {
          final data = snapshot.data!;
          return ListTile(
            title: Text(data.name),
            subtitle: TText(
              "vocab-list-list-subtitle",
              args: {"count": data.count},
            ),
            onTap: () async {
              final updated = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      VocabListDetailPage(vocabListId: vocabList.id),
                ),
              );
              if (updated == true) {
                _refresh();
              }
            },
            trailing: Icon(Icons.arrow_forward_ios),
          );
        }
        return LoadingIndicator();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("nav-vocabularies")),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final apiProvider = context.read<APIProvider>();
          final vocabList = await apiProvider.createVocabList("New List", "");

          final vocabUpdateWidget = VocabListUpdate(
            vocabListDetail: await apiProvider.getVocabListDetail(vocabList.id),
          );

          if (!context.mounted) return;
          Navigator.push<({bool deleted, bool updated})>(
            context,
            MaterialPageRoute(builder: (context) => vocabUpdateWidget),
          ).then((result) {
            if (result != null && result.deleted == false) {
              print("refreshed");
              _refresh();
            }
          });
        },
      ),
      body: FutureBuilder<({int count, List<VocabList> lists})>(
        future: _future,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState == ConnectionState.waiting) {
            return LoadingIndicator();
          } else if (asyncSnapshot.hasError) {
            return ErrorDisplay(
              message: context.read<TranslationProvider>().t(
                'error-loading-vocab-lists',
              ),
              error: asyncSnapshot.error.toString(),
            );
          } else if (!asyncSnapshot.hasData) {
            return Center(child: TText("error-no-data"));
          }
          return ListView.builder(
            shrinkWrap: true,
            itemCount: asyncSnapshot.data!.lists.length,
            itemBuilder: (context, index) {
              final vocabList = asyncSnapshot.data!.lists[index];
              return buildItem(context, vocabList);
            },
          );
        },
      ),
    );
  }
}

class VocabListDetailPage extends StatefulWidget {
  final String vocabListId;

  const VocabListDetailPage({super.key, required this.vocabListId});

  @override
  State<VocabListDetailPage> createState() => _VocabListDetailPageState();
}

class _VocabListDetailPageState extends State<VocabListDetailPage> {
  late Future _future;
  bool changed = false;

  @override
  void initState() {
    super.initState();
    _future = context.read<APIProvider>().getVocabListDetail(
      widget.vocabListId,
    );
  }

  void _refresh() {
    setState(() {
      _future = context.read<APIProvider>().getVocabListDetail(
        widget.vocabListId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        // TODO: create new Loader class to reduce code duplication
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError) {
          return ErrorScaffold(
            message: context.read<TranslationProvider>().t(
              'error-loading-vocab-list-details',
            ),
            error: snapshot.error.toString(),
          );
        } else if (!snapshot.hasData) {
          return Center(child: TText("error-no-data"));
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(snapshot.data!.name),
            leading: IconButton(
              onPressed: _closePage,
              icon: Icon(Icons.arrow_back),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return VocabPractisePage(listId: snapshot.data!.id);
                      },
                    ),
                  );
                },
                icon: Icon(Icons.school),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => updatePressed(context, snapshot.data!),
            child: Icon(Icons.edit),
          ),
          body: snapshot.data!.vocabs.isNotEmpty
              ? ListView.builder(
                  itemCount: snapshot.data!.vocabs.length,
                  itemBuilder: (context, index) {
                    final vocab = snapshot.data!.vocabs[index];
                    return ListTile(
                      title: Text(vocab.source),
                      subtitle: Text(vocab.translation),
                    );
                  },
                )
              : Center(
                  child: TText(
                    "vocab-list-empty",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ),
        );
      },
    );
  }

  void _closePage() {
    Navigator.pop(context, changed);
  }

  Future<void> updatePressed(
    BuildContext context,
    VocabListDetail vocabListDetail,
  ) async {
    await showDialog(
      context: context,
      builder: (context) => VocabListUpdate(vocabListDetail: vocabListDetail),
    ).then((result) {
      if (result != null) {
        final updated = result.updated as bool;
        final deleted = result.deleted as bool;
        if (updated || deleted) {
          setState(() {
            changed = true;
          });
        }
        if (deleted) {
          _closePage();
        } else if (updated) {
          _refresh();
        }
      }
    });
  }
}

class VocabListUpdate extends StatefulWidget {
  final VocabListDetail vocabListDetail;

  const VocabListUpdate({super.key, required this.vocabListDetail});

  @override
  State<VocabListUpdate> createState() => _VocabListUpdateState();
}

class _VocabListUpdateState extends State<VocabListUpdate> {
  final nameController = TextEditingController();
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  List<Vocab> vocabs = [];

  List<Map<String, dynamic>> performedChanges = [];

  @override
  void initState() {
    super.initState();
    nameController.text = widget.vocabListDetail.name;
    vocabs = List.from(widget.vocabListDetail.vocabs);
  }

  void _addChange(Map<String, dynamic> change) {
    performedChanges.add(change);
  }

  void _addVocab(String source, String translation) {
    if (source.isEmpty || translation.isEmpty) return;
    final newIndex = vocabs.length;
    final newVocab = Vocab(
      id: 'new_${DateTime.now().millisecondsSinceEpoch}',
      source: source,
      translation: translation,
    );
    setState(() {
      vocabs.add(newVocab);
      _listKey.currentState?.insertItem(newIndex);
    });
    _addChange({'action': 'add', 'vocab': newVocab});
  }

  void _removeVocab(Vocab vocab) {
    final index = vocabs.indexOf(vocab);
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => builtItem(vocab, animation),
    );
    setState(() {
      vocabs.removeAt(index);
    });
    _addChange({'action': 'delete', 'vocab': vocab});
  }

  void _updateVocab(Vocab vocab, String source, String translation) {
    final index = vocabs.indexOf(vocab);
    setState(() {
      vocabs[index] = Vocab(
        id: vocab.id,
        source: source,
        translation: translation,
      );
    });
    _addChange({
      'action': 'update',
      'vocab': vocab,
      'source': source,
      'translation': translation,
    });
  }

  void _closePage() async {
    // TODO: add deep comparison (adding and deleting => no changes)
    if (performedChanges.isNotEmpty ||
        nameController.text != widget.vocabListDetail.name) {
      final discardChanges = await showDiscardChangesDialog(context);
      if (discardChanges != true) return;
    }
    Navigator.pop(context);
  }

  Widget builtItem(Vocab vocab, Animation<double> animation) {
    return SlideTransition(
      position: animation.drive(
        Tween<Offset>(
          begin: Offset(1, 0),
          end: Offset(0, 0),
        ).chain(CurveTween(curve: Curves.easeInOut)),
      ),
      child: ListTile(
        title: Text(vocab.source),
        subtitle: Text(vocab.translation),
        trailing: IconButton(
          onPressed: () => _removeVocab(vocab),
          icon: Icon(Icons.delete),
        ),
        onTap: () {
          showDialog(
            context: context,
            builder: (context) => buildVocabUpdateDialog(
              context,
              source: vocab.source,
              translation: vocab.translation,
            ),
          ).then((result) {
            if (result != null &&
                (result.source != vocab.source ||
                    result.translation != vocab.translation)) {
              _updateVocab(vocab, result.source, result.translation);
            }
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: _closePage, icon: Icon(Icons.close)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: context.read<TranslationProvider>().t(
                  'vocab-list-name',
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: AnimatedList(
                itemBuilder: (context, index, animation) =>
                    builtItem(vocabs[index], animation),
                key: _listKey,
                initialItemCount: vocabs.length,
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => submitChanges(context),
                  child: TText('vocab-list-update-button'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () async {
                    final confirm = await showDeleteConfirmationDialog(
                      context,
                      widget.vocabListDetail.name,
                    );
                    if (confirm != true) return;
                    await context.read<APIProvider>().deleteVocabList(
                      widget.vocabListDetail.id,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context, (updated: false, deleted: true));
                  },
                  child: TText("vocab-list-delete-button"),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => buildVocabUpdateDialog(context),
          ).then((result) {
            if (result != null) {
              _addVocab(result.source, result.translation);
            }
          });
        },
        child: Icon(Icons.add),
      ),
    );
  }

  AlertDialog buildVocabUpdateDialog(
    BuildContext context, {
    String source = '',
    String translation = '',
  }) {
    final sourceController = TextEditingController(text: source);
    final translationController = TextEditingController(text: translation);
    return AlertDialog(
      title: TText('vocab-update-dialog-title'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: sourceController,
            decoration: InputDecoration(
              labelText: context.read<TranslationProvider>().t('vocab-source'),
            ),
          ),
          TextField(
            controller: translationController,
            decoration: InputDecoration(
              labelText: context.read<TranslationProvider>().t(
                "vocab-translation",
              ),
            ),
          ),
        ],
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            final source = sourceController.text;
            final translation = translationController.text;
            Navigator.pop(context, (source: source, translation: translation));
          },
          child: TText('vocab-update-dialog-submit'),
        ),
      ],
    );
  }

  void submitChanges(BuildContext context) async {
    List<Vocab> newVocabs = [];
    List<Vocab> deletedVocabs = [];
    List<({Vocab vocab, String source, String translation})> updatedVocabs = [];

    for (var change in performedChanges) {
      switch (change['action']) {
        case 'add':
          newVocabs.add(change['vocab']);

        case 'update':
          assert(!deletedVocabs.contains(change['vocab']));
          if (newVocabs.contains(change['vocab'])) {
            final index = newVocabs.indexOf(change['vocab']);
            newVocabs[index] = Vocab(
              id: change['vocab'].id,
              source: change['source'],
              translation: change['translation'],
            );
            break;
          }
          updatedVocabs.add((
            vocab: change['vocab'],
            source: change['source'],
            translation: change['translation'],
          ));

        case 'delete':
          if (newVocabs.contains(change['vocab'])) {
            newVocabs.remove(change['vocab']);
            break;
          }
          updatedVocabs.removeWhere(
            (element) => element.vocab == change['vocab'],
          );
          deletedVocabs.add(change['vocab']);
      }
    }

    print("New Vocabs: $newVocabs");
    print("Deleted Vocabs: $deletedVocabs");
    print("Updated Vocabs: $updatedVocabs");

    final deleteConfirmed = (await showDeleteConfirmationDialog(
      context,
      "vocabs",
    ))!;

    if (deleteConfirmed) {
      final apiProvider = context.read<APIProvider>();

      for (var vocab in newVocabs) {
        await apiProvider.createVocab(
          vocab.source,
          vocab.translation,
          widget.vocabListDetail.id,
        );
      }
      for (var vocab in deletedVocabs) {
        await apiProvider.deleteVocab(vocab.id);
      }
      for (var update in updatedVocabs) {
        await apiProvider.updateVocab(
          update.vocab.id,
          update.source,
          update.translation,
        );
      }

      if (nameController.text != widget.vocabListDetail.name &&
          context.mounted) {
        await apiProvider.updateVocabList(
          widget.vocabListDetail.id,
          nameController.text,
        );
      }
    }

    if (!context.mounted) return;
    Navigator.pop(context, (
      updated:
          newVocabs.isNotEmpty ||
          deletedVocabs.isNotEmpty ||
          updatedVocabs.isNotEmpty,
      deleted: false,
    ));
  }
}

class VocabUpdate extends StatefulWidget {
  final Vocab vocab;

  const VocabUpdate({super.key, required this.vocab});

  @override
  State<VocabUpdate> createState() => _VocabUpdateState();
}

class _VocabUpdateState extends State<VocabUpdate> {
  final sourceController = TextEditingController();
  final translationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    sourceController.text = widget.vocab.source;
    translationController.text = widget.vocab.translation;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: sourceController,
              decoration: InputDecoration(
                labelText: context.read<TranslationProvider>().t(
                  'vocab-source',
                ),
              ),
            ),
            TextField(
              controller: translationController,
              decoration: InputDecoration(
                labelText: context.read<TranslationProvider>().t(
                  "vocab-translation",
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final newSource = sourceController.text;
                    final newTranslation = translationController.text;
                    await context.read<APIProvider>().updateVocab(
                      widget.vocab.id,
                      newSource,
                      newTranslation,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  },
                  child: TText('vocab-update-button'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () async {
                    await context.read<APIProvider>().deleteVocab(
                      widget.vocab.id,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  },
                  child: TText("vocab-delete-button"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
