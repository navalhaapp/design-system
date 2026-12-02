import 'package:flutter/material.dart';

import '../theme/ds_theme.dart';
import '../tokens/ds_radius.dart';
import '../tokens/ds_shadows.dart';
import '../tokens/ds_spacing.dart';

/// Container de superfície com borda, raio e (opcional) sombra.
///
/// ```dart
/// DsCard(
///   onTap: () => openDetails(order),
///   child: Text(order.title),
/// );
/// ```
class DsCard extends StatelessWidget {
  /// Cria um card.
  const DsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(DsSpacing.lg),
    this.onTap,
    this.elevated = false,
  });

  /// Conteúdo.
  final Widget child;

  /// Padding interno (padrão: [DsSpacing.lg]).
  final EdgeInsetsGeometry padding;

  /// Torna o card clicável.
  final VoidCallback? onTap;

  /// Aplica [DsShadows.md] em vez de [DsShadows.sm].
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final c = context.dsColors;

    Widget content = Padding(padding: padding, child: child);
    if (onTap != null) {
      content = InkWell(
        onTap: onTap,
        borderRadius: DsRadius.lgAll,
        hoverColor: c.surfaceMuted,
        splashColor: c.primarySubtle,
        highlightColor: Colors.transparent,
        child: content,
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: DsRadius.lgAll,
        boxShadow: elevated ? DsShadows.md : DsShadows.sm,
      ),
      child: Material(
        color: c.surface,
        shape: RoundedRectangleBorder(
          borderRadius: DsRadius.lgAll,
          side: BorderSide(color: c.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: content,
      ),
    );
  }
}
