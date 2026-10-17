import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import 'course.dart';

class ContentInformationRouterArguments {
  final ContentInformationDetailed contentInformation;
  final Color? color;

  const ContentInformationRouterArguments({
    required this.contentInformation,
    this.color,
  });
}
