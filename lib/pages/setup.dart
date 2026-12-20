import 'package:easy_localization/easy_localization.dart';
import 'package:file_sized/file_sized.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../database.dart';
import '../models/course.dart';
import '../provider/api_provider.dart';
import '../services/practice/progress.dart';
import '../shared_config.dart';
import '../widgets/operations.dart';
import '../widgets/utils.dart';

class _WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .max,
      children: [
        Spacer(),
        SizedBox(
          width: 250,
          height: 250,
          child: Image(
            image: AssetImage("assets/images/runtime/icon_inverted.png"),
          ),
        ),
        SizedBox(height: 16),
        TText("welcome", style: Theme.of(context).textTheme.headlineMedium),
        Spacer(),
      ],
    );
  }
}

class _LanguageSelectionPage extends StatelessWidget {
  const _LanguageSelectionPage({
    required this.selectedLanguage,
    required this.onLanguageChange,
  });

  final ManifestLanguage? selectedLanguage;
  final ValueChanged<ManifestLanguage?> onLanguageChange;

  @override
  Widget build(BuildContext context) {
    return currentManifest != null
        ? Column(
            children: [
              TText(
                "welcome-language",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: RadioGroup<ManifestLanguage>(
                  groupValue: selectedLanguage,
                  onChanged: onLanguageChange,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        for (final lang
                            in currentManifest!.languages
                              ..sort((a, b) => a.name.compareTo(b.name)))
                          RadioListTile(value: lang, title: Text(lang.name)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        : ErrorDisplay(
            message: context.tr("error-offline-language"),
            error: context.tr("error-offline-subtitle"),
          );
  }
}

class _LanguageDownloadPage extends StatefulWidget {
  const _LanguageDownloadPage({
    required this.language,
    required this.onComplete,
    required this.onStarted,
  });

  final ManifestLanguage? language;
  final VoidCallback onStarted;
  final VoidCallback onComplete;

  @override
  State<_LanguageDownloadPage> createState() => _LanguageDownloadPageState();
}

class _LanguageDownloadPageState extends State<_LanguageDownloadPage> {
  bool started = false;
  bool complete = false;
  Object? error;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Spacer(),
        if (error != null) ...[
          ErrorDisplay(
            message: context.tr("settings-course-language-download-failed"),
            error: error.toString(),
          ),
        ] else if (!started) ...[
          TText(
            "settings-course-language-download-confirm",
            args: [widget.language!.name],
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 36),
          TText(
            "settings-course-language-download-confirm-subtitle",
            args: [FileSize.b(widget.language!.size).format()],
          ),
          SizedBox(height: 36),
          TextButton(
            onPressed: () {
              setState(() {
                started = true;
              });
              widget.onStarted();
            },
            child: TText("button-download"),
          ),
        ] else if (complete) ...[
          TText(
            "settings-course-language-download-finished",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ] else ...[
          TText(
            "settings-course-language-download-progress",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          SizedBox(height: 24),
          ProgressWidget(
            tasks: [
              () =>
                  context.read<APIProvider>().installLanguage(widget.language!),
            ],
            onComplete: () {
              if (mounted) setState(() => complete = true);
              widget.onComplete();
            },
            onError: (exception) {
              if (mounted) setState(() => error = exception);
            },
          ),
        ],
        Spacer(),
      ],
    );
  }
}

class SetupPage extends StatefulWidget {
  const SetupPage({super.key});

  @override
  State<SetupPage> createState() => _SetupPageState();
}

class _SetupPageState extends State<SetupPage> {
  PageController pageController = PageController(initialPage: 0);

  int selectedPage = 0;

  ManifestLanguage? selectedLanguage;
  bool downloadStarted = false;
  bool downloadComplete = false;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: themeFromColor(context, Colors.green),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: PageView(
                    controller: pageController,
                    onPageChanged: (value) =>
                        setState(() => selectedPage = value),
                    physics: downloadStarted
                        ? NeverScrollableScrollPhysics()
                        : PageScrollPhysics(),
                    children: [
                      _WelcomePage(),
                      _LanguageSelectionPage(
                        selectedLanguage: selectedLanguage,
                        onLanguageChange: (value) =>
                            setState(() => selectedLanguage = value),
                      ),
                      if (currentManifest != null && selectedLanguage != null)
                        _LanguageDownloadPage(
                          language: selectedLanguage,
                          onComplete: () =>
                              setState(() => downloadComplete = true),
                          onStarted: () =>
                              setState(() => downloadStarted = true),
                        ),
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed:
                        !((selectedPage == 1 && selectedLanguage == null) ||
                            selectedPage == 2 && !downloadComplete)
                        ? () async {
                            if (selectedPage != 2) {
                              pageController.nextPage(
                                duration: Duration(milliseconds: 500),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              await setCourseLanguage(
                                context.read<Database>(),
                                selectedLanguage!.id,
                              );
                              if (context.mounted) {
                                await context
                                    .read<APIProvider>()
                                    .refreshCourse();
                              }
                              if (context.mounted) context.go("/home");
                            }
                          }
                        : null,
                    child: TText("button-next"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
