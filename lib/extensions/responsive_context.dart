import 'package:den_ai/consts/consts.dart';
import 'package:flutter/material.dart';

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => !isDesktop;
  bool get isDesktop => screenWidth >= 550;
  bool get isWide => screenWidth > UIConsts.workspaceWidth;
}
