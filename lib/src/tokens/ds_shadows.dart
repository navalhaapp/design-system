import 'package:flutter/painting.dart';

/// Elevações (sombras).
abstract final class DsShadows {
  /// Sem sombra.
  static const List<BoxShadow> none = [];

  /// Sombra sutil — cards em repouso.
  static const List<BoxShadow> sm = [
    BoxShadow(color: Color(0x0F000000), blurRadius: 2, offset: Offset(0, 1)),
  ];

  /// Sombra média — cards em destaque, menus.
  static const List<BoxShadow> md = [
    BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x0A000000), blurRadius: 2, offset: Offset(0, 1)),
  ];

  /// Sombra forte — diálogos, overlays.
  static const List<BoxShadow> lg = [
    BoxShadow(color: Color(0x1F000000), blurRadius: 24, offset: Offset(0, 12)),
  ];
}
