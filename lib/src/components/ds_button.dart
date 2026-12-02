import 'package:flutter/material.dart';

import '../theme/ds_colors.dart';
import '../theme/ds_theme.dart';
import '../tokens/ds_radius.dart';
import '../tokens/ds_spacing.dart';

/// Variações visuais do [DsButton].
enum DsButtonVariant {
  /// Ação principal da tela (use uma por contexto).
  primary,

  /// Ação secundária, com contorno.
  secondary,

  /// Ação terciária, sem fundo nem borda.
  ghost,

  /// Ação destrutiva (excluir, cancelar assinatura…).
  danger,
}

/// Tamanhos do [DsButton].
enum DsButtonSize {
  /// 32px de altura.
  sm(32, DsSpacing.md, 16),

  /// 40px de altura (padrão).
  md(40, DsSpacing.lg, 18),

  /// 48px de altura.
  lg(48, DsSpacing.xl, 20);

  const DsButtonSize(this.height, this.horizontalPadding, this.iconSize);

  /// Altura mínima.
  final double height;

  /// Padding horizontal.
  final double horizontalPadding;

  /// Tamanho dos ícones.
  final double iconSize;
}

/// Botão do design system.
///
/// ```dart
/// DsButton(label: 'Salvar', onPressed: _save);
/// DsButton(
///   label: 'Excluir',
///   variant: DsButtonVariant.danger,
///   leadingIcon: Icons.delete_outline,
///   onPressed: _delete,
/// );
/// ```
///
/// Passe `onPressed: null` para desabilitar. Com [isLoading] o botão
/// mostra um spinner e ignora toques.
class DsButton extends StatelessWidget {
  /// Cria um botão.
  const DsButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = DsButtonVariant.primary,
    this.size = DsButtonSize.md,
    this.leadingIcon,
    this.trailingIcon,
    this.isLoading = false,
    this.expand = false,
  });

  /// Texto do botão.
  final String label;

  /// Callback de toque. `null` desabilita o botão.
  final VoidCallback? onPressed;

  /// Variação visual.
  final DsButtonVariant variant;

  /// Tamanho.
  final DsButtonSize size;

  /// Ícone antes do texto.
  final IconData? leadingIcon;

  /// Ícone depois do texto.
  final IconData? trailingIcon;

  /// Mostra um spinner e bloqueia toques.
  final bool isLoading;

  /// Ocupa toda a largura disponível.
  final bool expand;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final c = context.dsColors;
    final t = context.dsText;
    final palette = _palette(c);

    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(0, size.height)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: size.horizontalPadding),
      ),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: DsRadius.mdAll),
      ),
      textStyle: WidgetStatePropertyAll(t.label),
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return palette.background == Colors.transparent
              ? Colors.transparent
              : c.surfaceMuted;
        }
        if (states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.pressed)) {
          return palette.backgroundHover;
        }
        return palette.background;
      }),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? c.textDisabled
            : palette.foreground,
      ),
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return BorderSide(color: c.focusRing, width: 2);
        }
        if (palette.border == null) return BorderSide.none;
        return BorderSide(
          color: states.contains(WidgetState.disabled)
              ? c.border
              : palette.border!,
        );
      }),
      elevation: const WidgetStatePropertyAll(0),
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: VisualDensity.standard,
    );

    final content = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: DsSpacing.sm,
      children: [
        if (isLoading)
          SizedBox.square(
            dimension: size.iconSize - 2,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: onPressed == null ? c.textDisabled : palette.foreground,
            ),
          )
        else if (leadingIcon != null)
          Icon(leadingIcon, size: size.iconSize),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        if (trailingIcon != null && !isLoading)
          Icon(trailingIcon, size: size.iconSize),
      ],
    );

    final button = TextButton(
      onPressed: _enabled ? onPressed : null,
      style: style,
      child: content,
    );

    return Semantics(
      button: true,
      enabled: _enabled,
      label: isLoading ? '$label, carregando' : null,
      excludeSemantics: isLoading,
      child: expand ? SizedBox(width: double.infinity, child: button) : button,
    );
  }

  _ButtonPalette _palette(DsColors c) => switch (variant) {
        DsButtonVariant.primary => _ButtonPalette(
            background: c.primary,
            backgroundHover: c.primaryHover,
            foreground: c.onPrimary,
          ),
        DsButtonVariant.secondary => _ButtonPalette(
            background: c.surface,
            backgroundHover: c.surfaceMuted,
            foreground: c.textPrimary,
            border: c.border,
          ),
        DsButtonVariant.ghost => _ButtonPalette(
            background: Colors.transparent,
            backgroundHover: c.surfaceMuted,
            foreground: c.primary,
          ),
        DsButtonVariant.danger => _ButtonPalette(
            background: c.danger,
            backgroundHover: c.dangerHover,
            foreground: c.onDanger,
          ),
      };
}

class _ButtonPalette {
  const _ButtonPalette({
    required this.background,
    required this.backgroundHover,
    required this.foreground,
    this.border,
  });

  final Color background;
  final Color backgroundHover;
  final Color foreground;
  final Color? border;
}
