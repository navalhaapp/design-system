import 'package:flutter/material.dart';

import '../tokens/ds_radius.dart';
import '../tokens/ds_spacing.dart';
import 'ds_colors.dart';
import 'ds_text_styles.dart';

/// Constrói o [ThemeData] do app a partir dos tokens.
///
/// ```dart
/// MaterialApp(
///   theme: DsTheme.light(),
///   darkTheme: DsTheme.dark(),
/// );
/// ```
///
/// Além de registrar as extensões ([DsColors], [DsTextStyles]), o tema
/// mapeia os tokens para o `ColorScheme`/`TextTheme` do Material, para que
/// widgets nativos (AppBar, Dialog, SnackBar…) também sigam o design system.
abstract final class DsTheme {
  /// Tema claro. Passe [colors]/[text] para customizar (white-label).
  static ThemeData light({DsColors? colors, DsTextStyles? text}) => build(
        brightness: Brightness.light,
        colors: colors ?? DsColors.light,
        text: text ?? DsTextStyles.standard(),
      );

  /// Tema escuro. Passe [colors]/[text] para customizar (white-label).
  static ThemeData dark({DsColors? colors, DsTextStyles? text}) => build(
        brightness: Brightness.dark,
        colors: colors ?? DsColors.dark,
        text: text ?? DsTextStyles.standard(),
      );

  /// Constrói um tema a partir de qualquer conjunto de tokens.
  static ThemeData build({
    required Brightness brightness,
    required DsColors colors,
    required DsTextStyles text,
  }) {
    final c = colors;
    final scheme = ColorScheme.fromSeed(
      seedColor: c.primary,
      brightness: brightness,
    ).copyWith(
      primary: c.primary,
      onPrimary: c.onPrimary,
      primaryContainer: c.primarySubtle,
      onPrimaryContainer: c.onPrimarySubtle,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textSecondary,
      surfaceContainerHighest: c.surfaceMuted,
      error: c.danger,
      onError: c.onDanger,
      outline: c.border,
      outlineVariant: c.border,
    );

    final textTheme = TextTheme(
      displaySmall: text.display,
      headlineMedium: text.headline,
      titleLarge: text.title,
      bodyLarge: text.body,
      bodyMedium: text.bodySmall,
      labelLarge: text.label,
      bodySmall: text.caption,
    ).apply(bodyColor: c.textPrimary, displayColor: c.textPrimary);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.background,
      textTheme: textTheme,
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: text.title.copyWith(color: c.textPrimary),
        shape: Border(bottom: BorderSide(color: c.border)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        shape: const RoundedRectangleBorder(borderRadius: DsRadius.xlAll),
        titleTextStyle: text.title.copyWith(color: c.textPrimary),
        contentTextStyle: text.body.copyWith(color: c.textSecondary),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.textPrimary,
        contentTextStyle: text.bodySmall.copyWith(color: c.surface),
        shape: const RoundedRectangleBorder(borderRadius: DsRadius.mdAll),
        insetPadding: const EdgeInsets.all(DsSpacing.lg),
      ),
      extensions: [c, text],
    );
  }
}

/// Atalhos para ler os tokens do tema atual.
extension DsThemeContext on BuildContext {
  /// Cores semânticas do tema atual (fallback: [DsColors.light]).
  DsColors get dsColors =>
      Theme.of(this).extension<DsColors>() ?? DsColors.light;

  /// Escala tipográfica do tema atual (fallback: padrão).
  DsTextStyles get dsText =>
      Theme.of(this).extension<DsTextStyles>() ?? DsTextStyles.standard();
}
