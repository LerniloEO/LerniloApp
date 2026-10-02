import 'dart:ui';

import 'package:flutter/material.dart';

import 'course.dart';

class ContentInformationRouterArguments {
  final ContentInformationDetailed contentInformation;
  final Color? color;

  const ContentInformationRouterArguments({
    required this.contentInformation,
    this.color,
  });
}
