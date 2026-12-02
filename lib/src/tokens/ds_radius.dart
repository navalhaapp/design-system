import 'package:flutter/painting.dart';

/// Raios de borda.
abstract final class DsRadius {
  /// 4
  static const double sm = 4;

  /// 8
  static const double md = 8;

  /// 12
  static const double lg = 12;

  /// 16
  static const double xl = 16;

  /// Pílula / círculo.
  static const double full = 999;

  /// Atalho: `BorderRadius.circular(sm)`.
  static const smAll = BorderRadius.all(Radius.circular(sm));

  /// Atalho: `BorderRadius.circular(md)`.
  static const mdAll = BorderRadius.all(Radius.circular(md));

  /// Atalho: `BorderRadius.circular(lg)`.
  static const lgAll = BorderRadius.all(Radius.circular(lg));

  /// Atalho: `BorderRadius.circular(xl)`.
  static const xlAll = BorderRadius.all(Radius.circular(xl));

  /// Atalho: `BorderRadius.circular(full)`.
  static const fullAll = BorderRadius.all(Radius.circular(full));
}
