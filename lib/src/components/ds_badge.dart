import 'package:flutter/material.dart';

import '../theme/ds_theme.dart';
import '../tokens/ds_radius.dart';
import '../tokens/ds_spacing.dart';

/// Tons semânticos do [DsBadge].
enum DsBadgeTone {
  /// Informação neutra.
  neutral,

  /// Destaque da marca.
  brand,

  /// Sucesso / concluído.
  success,

  /// Atenção / pendente.
  warning,

  /// Erro / falha.
  danger,
}

/// Etiqueta curta de status.
///
/// ```dart
/// DsBadge(label: 'Pago', tone: DsBadgeTone.success);
/// ```
class DsBadge extends StatelessWidget {
  /// Cria um badge.
  const DsBadge({
    super.key,
    required this.label,
    this.tone = DsBadgeTone.neutral,
    this.icon,
  });

  /// Texto.
  final String label;

  /// Tom semântico.
  final DsBadgeTone tone;

  /// Ícone opcional antes do texto.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.dsColors;
    final (bg, fg) = switch (tone) {
      DsBadgeTone.neutral => (c.surfaceMuted, c.textSecondary),
      DsBadgeTone.brand => (c.primarySubtle, c.onPrimarySubtle),
      DsBadgeTone.success => (c.successSubtle, c.onSuccessSubtle),
      DsBadgeTone.warning => (c.warningSubtle, c.onWarningSubtle),
      DsBadgeTone.danger => (c.dangerSubtle, c.onDangerSubtle),
    };

    return DecoratedBox(
      decoration: BoxDecoration(color: bg, borderRadius: DsRadius.fullAll),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DsSpacing.sm,
          vertical: DsSpacing.xxs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: DsSpacing.xs,
          children: [
            if (icon != null) Icon(icon, size: 14, color: fg),
            Text(label, style: context.dsText.caption.copyWith(color: fg)),
          ],
        ),
      ),
    );
  }
}
