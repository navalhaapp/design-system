import 'package:flutter/material.dart';

/// Escala tipográfica do design system.
///
/// Os estilos não definem cor — a cor vem do contexto (`DefaultTextStyle`)
/// ou é aplicada com `.copyWith(color: context.dsColors.xxx)`.
/// Acesse via `context.dsText`.
@immutable
class DsTextStyles extends ThemeExtension<DsTextStyles> {
  /// Cria uma escala tipográfica.
  const DsTextStyles({
    required this.display,
    required this.headline,
    required this.title,
    required this.body,
    required this.bodySmall,
    required this.label,
    required this.caption,
  });

  /// Cria a escala padrão com uma [fontFamily] opcional.
  factory DsTextStyles.standard({String? fontFamily}) {
    TextStyle s(
      double size,
      double lineHeight,
      FontWeight weight, [
      double letterSpacing = 0,
    ]) =>
        TextStyle(
          fontFamily: fontFamily,
          fontSize: size,
          height: lineHeight / size,
          fontWeight: weight,
          letterSpacing: letterSpacing,
        );
    return DsTextStyles(
      display: s(36, 44, FontWeight.w700, -0.5),
      headline: s(28, 36, FontWeight.w700, -0.25),
      title: s(20, 28, FontWeight.w600),
      body: s(16, 24, FontWeight.w400),
      bodySmall: s(14, 20, FontWeight.w400),
      label: s(14, 20, FontWeight.w600, 0.1),
      caption: s(12, 16, FontWeight.w500, 0.2),
    );
  }

  /// 36/44 bold — títulos de página de destaque.
  final TextStyle display;

  /// 28/36 bold — títulos de seção.
  final TextStyle headline;

  /// 20/28 semibold — títulos de card/diálogo.
  final TextStyle title;

  /// 16/24 — texto corrido.
  final TextStyle body;

  /// 14/20 — texto secundário.
  final TextStyle bodySmall;

  /// 14/20 semibold — botões, labels de campos.
  final TextStyle label;

  /// 12/16 — legendas, badges.
  final TextStyle caption;

  @override
  DsTextStyles copyWith({
    TextStyle? display,
    TextStyle? headline,
    TextStyle? title,
    TextStyle? body,
    TextStyle? bodySmall,
    TextStyle? label,
    TextStyle? caption,
  }) {
    return DsTextStyles(
      display: display ?? this.display,
      headline: headline ?? this.headline,
      title: title ?? this.title,
      body: body ?? this.body,
      bodySmall: bodySmall ?? this.bodySmall,
      label: label ?? this.label,
      caption: caption ?? this.caption,
    );
  }

  @override
  DsTextStyles lerp(DsTextStyles? other, double t) {
    if (other == null) return this;
    TextStyle l(TextStyle a, TextStyle b) => TextStyle.lerp(a, b, t)!;
    return DsTextStyles(
      display: l(display, other.display),
      headline: l(headline, other.headline),
      title: l(title, other.title),
      body: l(body, other.body),
      bodySmall: l(bodySmall, other.bodySmall),
      label: l(label, other.label),
      caption: l(caption, other.caption),
    );
  }
}
