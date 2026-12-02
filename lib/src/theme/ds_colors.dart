import 'package:flutter/material.dart';

import '../tokens/ds_palette.dart';

/// Tokens **semânticos** de cor: o que a cor significa, não qual é.
///
/// É um [ThemeExtension], então troca automaticamente entre light/dark
/// e anima na transição de tema. Acesse via `context.dsColors`.
@immutable
class DsColors extends ThemeExtension<DsColors> {
  /// Cria um conjunto de cores semânticas.
  const DsColors({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.border,
    required this.borderStrong,
    required this.textPrimary,
    required this.textSecondary,
    required this.textDisabled,
    required this.primary,
    required this.primaryHover,
    required this.onPrimary,
    required this.primarySubtle,
    required this.onPrimarySubtle,
    required this.success,
    required this.successSubtle,
    required this.onSuccessSubtle,
    required this.warning,
    required this.warningSubtle,
    required this.onWarningSubtle,
    required this.danger,
    required this.dangerHover,
    required this.onDanger,
    required this.dangerSubtle,
    required this.onDangerSubtle,
    required this.focusRing,
  });

  /// Fundo da tela.
  final Color background;

  /// Fundo de cards, inputs, sheets.
  final Color surface;

  /// Superfície secundária (hover, áreas de destaque leve).
  final Color surfaceMuted;

  /// Borda padrão.
  final Color border;

  /// Borda com mais contraste (hover de input).
  final Color borderStrong;

  /// Texto principal.
  final Color textPrimary;

  /// Texto de apoio.
  final Color textSecondary;

  /// Texto desabilitado.
  final Color textDisabled;

  /// Cor de ação principal.
  final Color primary;

  /// Ação principal em hover/pressed.
  final Color primaryHover;

  /// Conteúdo sobre [primary].
  final Color onPrimary;

  /// Fundo suave da marca.
  final Color primarySubtle;

  /// Conteúdo sobre [primarySubtle].
  final Color onPrimarySubtle;

  /// Sucesso.
  final Color success;

  /// Fundo suave de sucesso.
  final Color successSubtle;

  /// Conteúdo sobre [successSubtle].
  final Color onSuccessSubtle;

  /// Alerta.
  final Color warning;

  /// Fundo suave de alerta.
  final Color warningSubtle;

  /// Conteúdo sobre [warningSubtle].
  final Color onWarningSubtle;

  /// Erro / ação destrutiva.
  final Color danger;

  /// Ação destrutiva em hover/pressed.
  final Color dangerHover;

  /// Conteúdo sobre [danger].
  final Color onDanger;

  /// Fundo suave de erro.
  final Color dangerSubtle;

  /// Conteúdo sobre [dangerSubtle].
  final Color onDangerSubtle;

  /// Anel de foco (acessibilidade por teclado).
  final Color focusRing;

  /// Tema claro padrão.
  static const light = DsColors(
    background: DsPalette.neutral50,
    surface: DsPalette.neutral0,
    surfaceMuted: DsPalette.neutral100,
    border: DsPalette.neutral200,
    borderStrong: DsPalette.neutral400,
    textPrimary: DsPalette.neutral900,
    textSecondary: DsPalette.neutral600,
    textDisabled: DsPalette.neutral400,
    primary: DsPalette.brand600,
    primaryHover: DsPalette.brand700,
    onPrimary: DsPalette.neutral0,
    primarySubtle: DsPalette.brand50,
    onPrimarySubtle: DsPalette.brand700,
    success: DsPalette.green600,
    successSubtle: DsPalette.green50,
    onSuccessSubtle: DsPalette.green700,
    warning: DsPalette.amber700,
    warningSubtle: DsPalette.amber50,
    onWarningSubtle: DsPalette.amber700,
    danger: DsPalette.red600,
    dangerHover: DsPalette.red700,
    onDanger: DsPalette.neutral0,
    dangerSubtle: DsPalette.red50,
    onDangerSubtle: DsPalette.red700,
    focusRing: DsPalette.brand400,
  );

  /// Tema escuro padrão.
  static const dark = DsColors(
    background: DsPalette.neutral950,
    surface: DsPalette.neutral900,
    surfaceMuted: DsPalette.neutral800,
    border: DsPalette.neutral700,
    borderStrong: DsPalette.neutral500,
    textPrimary: DsPalette.neutral50,
    textSecondary: DsPalette.neutral400,
    textDisabled: DsPalette.neutral600,
    primary: DsPalette.brand400,
    primaryHover: DsPalette.brand300,
    onPrimary: DsPalette.neutral950,
    primarySubtle: DsPalette.brand900,
    onPrimarySubtle: DsPalette.brand100,
    success: DsPalette.green400,
    successSubtle: DsPalette.green900,
    onSuccessSubtle: DsPalette.green400,
    warning: DsPalette.amber400,
    warningSubtle: DsPalette.amber900,
    onWarningSubtle: DsPalette.amber400,
    danger: DsPalette.red400,
    dangerHover: DsPalette.red600,
    onDanger: DsPalette.neutral950,
    dangerSubtle: DsPalette.red900,
    onDangerSubtle: DsPalette.red400,
    focusRing: DsPalette.brand300,
  );

  @override
  DsColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? border,
    Color? borderStrong,
    Color? textPrimary,
    Color? textSecondary,
    Color? textDisabled,
    Color? primary,
    Color? primaryHover,
    Color? onPrimary,
    Color? primarySubtle,
    Color? onPrimarySubtle,
    Color? success,
    Color? successSubtle,
    Color? onSuccessSubtle,
    Color? warning,
    Color? warningSubtle,
    Color? onWarningSubtle,
    Color? danger,
    Color? dangerHover,
    Color? onDanger,
    Color? dangerSubtle,
    Color? onDangerSubtle,
    Color? focusRing,
  }) {
    return DsColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textDisabled: textDisabled ?? this.textDisabled,
      primary: primary ?? this.primary,
      primaryHover: primaryHover ?? this.primaryHover,
      onPrimary: onPrimary ?? this.onPrimary,
      primarySubtle: primarySubtle ?? this.primarySubtle,
      onPrimarySubtle: onPrimarySubtle ?? this.onPrimarySubtle,
      success: success ?? this.success,
      successSubtle: successSubtle ?? this.successSubtle,
      onSuccessSubtle: onSuccessSubtle ?? this.onSuccessSubtle,
      warning: warning ?? this.warning,
      warningSubtle: warningSubtle ?? this.warningSubtle,
      onWarningSubtle: onWarningSubtle ?? this.onWarningSubtle,
      danger: danger ?? this.danger,
      dangerHover: dangerHover ?? this.dangerHover,
      onDanger: onDanger ?? this.onDanger,
      dangerSubtle: dangerSubtle ?? this.dangerSubtle,
      onDangerSubtle: onDangerSubtle ?? this.onDangerSubtle,
      focusRing: focusRing ?? this.focusRing,
    );
  }

  @override
  DsColors lerp(DsColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return DsColors(
      background: l(background, other.background),
      surface: l(surface, other.surface),
      surfaceMuted: l(surfaceMuted, other.surfaceMuted),
      border: l(border, other.border),
      borderStrong: l(borderStrong, other.borderStrong),
      textPrimary: l(textPrimary, other.textPrimary),
      textSecondary: l(textSecondary, other.textSecondary),
      textDisabled: l(textDisabled, other.textDisabled),
      primary: l(primary, other.primary),
      primaryHover: l(primaryHover, other.primaryHover),
      onPrimary: l(onPrimary, other.onPrimary),
      primarySubtle: l(primarySubtle, other.primarySubtle),
      onPrimarySubtle: l(onPrimarySubtle, other.onPrimarySubtle),
      success: l(success, other.success),
      successSubtle: l(successSubtle, other.successSubtle),
      onSuccessSubtle: l(onSuccessSubtle, other.onSuccessSubtle),
      warning: l(warning, other.warning),
      warningSubtle: l(warningSubtle, other.warningSubtle),
      onWarningSubtle: l(onWarningSubtle, other.onWarningSubtle),
      danger: l(danger, other.danger),
      dangerHover: l(dangerHover, other.dangerHover),
      onDanger: l(onDanger, other.onDanger),
      dangerSubtle: l(dangerSubtle, other.dangerSubtle),
      onDangerSubtle: l(onDangerSubtle, other.onDangerSubtle),
      focusRing: l(focusRing, other.focusRing),
    );
  }
}
