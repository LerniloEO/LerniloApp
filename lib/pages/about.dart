import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../database.dart';
import '../provider/api_provider.dart';
import '../widgets/utils.dart';

class AboutSentencesPage extends StatelessWidget {
  const AboutSentencesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: TText("settings-about-sentences")),
      body: SentenceList(),
    );
  }
}

class SentenceList extends StatefulWidget {
  const SentenceList({super.key});

  @override
  State<SentenceList> createState() => _SentenceListState();
}

class _SentenceListState extends State<SentenceList> {
  static const _pageSize = 100;

  final _scrollController = ScrollController();
  final List<Sentence> _sentences = [];

  bool _isLoading = false;
  bool _hasMore = true;
  Object? _error;

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);
    _loadNextPage();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.extentAfter < 500) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoading || !_hasMore) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final page = await context.read<APIProvider>().getSentences(
        _pageSize,
        _sentences.isEmpty ? null : _sentences.last.id,
      );

      if (!mounted) return;

      setState(() {
        _sentences.addAll(page);
        _hasMore = page.length == _pageSize;
        _isLoading = false;
      });

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !_scrollController.hasClients) return;

        if (_scrollController.position.extentAfter < 500) {
          _loadNextPage();
        }
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                SizedBox(
                  width: 150,
                  height: 150,
                  child: Image.asset("assets/images/runtime/icon_inverted.png"),
                ),
                const SizedBox(height: 24),
                TText(
                  "settings-about-sentences-origin",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final sentence = _sentences[index];

            return ListTile(
              title: Text(sentence.content),
              subtitle: TText("settings-about-sentences-author", args: [sentence.author]),
              onTap: () {
                final messenger = ScaffoldMessenger.of(context);

                messenger.hideCurrentSnackBar();

                messenger.showSnackBar(
                  SnackBar(
                    content: TText("settings-about-sentences-origin-open"),
                    duration: const Duration(seconds: 4),
                    persist: false,
                    behavior: SnackBarBehavior.floating,
                    action: SnackBarAction(
                      label: context.tr(
                        "settings-about-sentences-origin-open-button",
                      ),
                      onPressed: () => _openSentenceUrl(sentence.id),
                    ),
                  ),
                );
              },
            );
          }, childCount: _sentences.length),
        ),

        if (_hasMore)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: _error != null
                  ? ErrorDisplay(
                      message: context.tr("settings-about-sentences-failed"),
                      retry: _loadNextPage,
                    )
                  : const Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}

Future<void> _openSentenceUrl(String sentenceId) async {
  final uri = Uri.parse("https://tatoeba.org/sentences/show/$sentenceId");
  if (!await launchUrl(uri, mode: LaunchMode.platformDefault)) {
    throw Exception("Could not launch $uri");
  }
}
