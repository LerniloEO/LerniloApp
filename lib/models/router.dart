import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../database.dart';

class SentenceInformationRouterArguments {
  final Map<Sentence, Sentence?> sentences;
  final Color? color;

  const SentenceInformationRouterArguments({
    required this.sentences,
    this.color,
  });
}
