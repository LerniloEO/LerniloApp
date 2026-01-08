import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lernilo/api_provider.dart';
import 'package:lernilo/models.dart';
import 'package:lernilo/settings.dart';
import 'package:lernilo/translation_provider.dart';
import 'package:lernilo/utils.dart';
import 'package:lernilo/vocab_practice.dart';
import 'package:provider/provider.dart';

class PageSelector extends StatefulWidget {
  const PageSelector({super.key});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    HomePage(),
    VocabPage(),
    NotImplementedPage(label: 'nav-favorites-not-implemented'),
    const Settings(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: context.watch<TranslationProvider>().t('nav-home'),
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: context.watch<TranslationProvider>().t('nav-vocabularies'),
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: context.watch<TranslationProvider>().t('nav-favorites'),
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: context.watch<TranslationProvider>().t('nav-settings'),
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("nav-home")),
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        final user = context.read<APIProvider>().user!;
                        final style = TextStyle(fontSize: 15);

                        return Dialog(
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TText(
                                  "home-user-info",
                                  args: {
                                    "name": user.name,
                                    "email": user.email,
                                    "isSuperuser": user.isSuperuser
                                        ? "true"
                                        : "false",
                                    "id": user.id,
                                  },
                                  style: style,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: TText("home-user-info-button"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<APIProvider>().logout();
                  },
                  child: TText("home-logout-button"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class VocabPage extends StatelessWidget {
  const VocabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("nav-vocabularies")),
      body: VocabListItems(),
    );
  }
}

class VocabListItems extends StatelessWidget {
  const VocabListItems({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<({int count, List<VocabList> lists})>(
      future: context.read<APIProvider>().getVocabLists(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError) {
          return ErrorDisplay(
            message: context.read<TranslationProvider>().t(
              'error-loading-vocab-lists',
            ),
            error: snapshot.error.toString(),
          );
        } else if (snapshot.hasData) {
          final data = snapshot.data!;
          return VocabListView(vocabLists: data.lists);
        } else {
          return Center(child: TText("error-no-data"));
        }
      },
    );
  }
}

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}

class VocabListView extends StatelessWidget {
  final List<VocabList> vocabLists;

  const VocabListView({super.key, required this.vocabLists});

  Future<({String name, int count})> getVocabListNameAndVocabCount(
    BuildContext context,
    VocabList vocabList,
  ) async {
    final apiProvider = context.read<APIProvider>();
    final vocabs = await apiProvider.getVocabs(limit: 0, listId: vocabList.id);
    return (name: vocabList.name, count: vocabs.count);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: vocabLists.length,
      itemBuilder: (context, index) {
        final vocabList = vocabLists[index];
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
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          VocabListDetailPage(vocabListId: vocabList.id),
                    ),
                  );
                },
                trailing: Icon(Icons.arrow_forward_ios),
              );
            }
            return LoadingIndicator();
          },
        );
      },
    );
  }
}

class VocabListDetailPage extends StatelessWidget {
  final String vocabListId;

  const VocabListDetailPage({super.key, required this.vocabListId});

  @override
  Widget build(BuildContext context) {
    final apiProvider = context.read<APIProvider>();
    return FutureBuilder(
      future: apiProvider.getVocabListDetail(vocabListId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return LoadingIndicator();
        } else if (snapshot.hasError) {
          // return Scaffold(
          //   appBar: AppBar(title: Text("Error")),
          //   body: ErrorDisplay(
          //     message: "Failed to load vocabulary list",
          //     error: snapshot.error.toString(),
          //   ),
          // );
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      VocabListUpdate(vocabListDetail: snapshot.data!),
                ),
              );
            },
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
                      trailing: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VocabUpdate(vocab: vocab),
                            ),
                          );
                        },
                        icon: Icon(Icons.edit),
                      ),
                      onLongPress: () async {
                        await Clipboard.setData(ClipboardData(text: vocab.id));
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: TText("vocab-id-clipboard-copy")),
                        );
                      },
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
}

class VocabListUpdate extends StatefulWidget {
  final VocabListDetail vocabListDetail;

  const VocabListUpdate({super.key, required this.vocabListDetail});

  @override
  State<VocabListUpdate> createState() => _VocabListUpdateState();
}

class _VocabListUpdateState extends State<VocabListUpdate> {
  final nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = widget.vocabListDetail.name;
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
              controller: nameController,
              decoration: InputDecoration(
                labelText: context.read<TranslationProvider>().t(
                  'vocab-list-name',
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final newName = nameController.text;
                    // For demonstration, we use a hardcoded list ID.
                    await context.read<APIProvider>().updateVocabList(
                      widget.vocabListDetail.id,
                      newName,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  },
                  child: TText('vocab-list-update-button'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () async {
                    await context.read<APIProvider>().deleteVocabList(
                      widget.vocabListDetail.id,
                    );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: TText("vocab-list-delete-button"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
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
