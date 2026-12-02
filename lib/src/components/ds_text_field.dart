import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/ds_theme.dart';
import '../tokens/ds_radius.dart';
import '../tokens/ds_spacing.dart';

/// Campo de texto do design system, com label acima do campo,
/// texto de ajuda e mensagem de erro.
///
/// ```dart
/// DsTextField(
///   label: 'E-mail',
///   hint: 'voce@exemplo.com',
///   keyboardType: TextInputType.emailAddress,
///   errorText: _emailError,
///   onChanged: (v) => setState(() => _email = v),
/// );
/// ```
class DsTextField extends StatelessWidget {
  /// Cria um campo de texto.
  const DsTextField({
    super.key,
    this.label,
    this.hint,
    this.helperText,
    this.errorText,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.prefixIcon,
    this.suffix,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLines = 1,
    this.autofocus = false,
  });

  /// Label exibido acima do campo.
  final String? label;

  /// Placeholder.
  final String? hint;

  /// Texto de ajuda abaixo do campo (oculto quando há [errorText]).
  final String? helperText;

  /// Mensagem de erro. Quando não-nula, o campo fica em estado de erro.
  final String? errorText;

  /// Controller do texto.
  final TextEditingController? controller;

  /// FocusNode opcional.
  final FocusNode? focusNode;

  /// Chamado a cada alteração.
  final ValueChanged<String>? onChanged;

  /// Chamado ao submeter (enter / ação do teclado).
  final ValueChanged<String>? onSubmitted;

  /// Ícone à esquerda.
  final IconData? prefixIcon;

  /// Widget à direita (ex.: botão de mostrar senha).
  final Widget? suffix;

  /// Oculta o texto (senhas).
  final bool obscureText;

  /// Habilita/desabilita o campo.
  final bool enabled;

  /// Somente leitura.
  final bool readOnly;

  /// Tipo de teclado.
  final TextInputType? keyboardType;

  /// Ação do teclado.
  final TextInputAction? textInputAction;

  /// Formatadores (máscaras).
  final List<TextInputFormatter>? inputFormatters;

  /// Número máximo de linhas.
  final int? maxLines;

  /// Foca automaticamente.
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final c = context.dsColors;
    final t = context.dsText;
    final hasError = errorText != null;

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: DsRadius.mdAll,
          borderSide: BorderSide(color: color, width: width),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: DsSpacing.xs + DsSpacing.xxs,
      children: [
        if (label != null)
          Text(
            label!,
            style: t.label.copyWith(
              color: enabled ? c.textPrimary : c.textDisabled,
            ),
          ),
        TextField(
          controller: controller,
          focusNode: focusNode,
          onChanged: onChanged,
          onSubmitted: onSubmitted,
          obscureText: obscureText,
          enabled: enabled,
          readOnly: readOnly,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          inputFormatters: inputFormatters,
          maxLines: obscureText ? 1 : maxLines,
          autofocus: autofocus,
          style: t.body.copyWith(
            color: enabled ? c.textPrimary : c.textDisabled,
          ),
          cursorColor: c.primary,
          decoration: InputDecoration(
            isDense: true,
            hintText: hint,
            hintStyle: t.body.copyWith(color: c.textDisabled),
            filled: true,
            fillColor: enabled ? c.surface : c.surfaceMuted,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: DsSpacing.md,
              vertical: DsSpacing.sm + DsSpacing.xxs,
            ),
            prefixIcon: prefixIcon == null
                ? null
                : Icon(prefixIcon, size: 20, color: c.textSecondary),
            suffixIcon: suffix,
            border: border(c.border),
            enabledBorder: border(hasError ? c.danger : c.border),
            disabledBorder: border(c.border),
            focusedBorder: border(hasError ? c.danger : c.primary, 2),
            errorBorder: border(c.danger),
            focusedErrorBorder: border(c.danger, 2),
          ),
        ),
        if (hasError)
          Semantics(
            liveRegion: true,
            child: Text(
              errorText!,
              style: t.caption.copyWith(color: c.danger),
            ),
          )
        else if (helperText != null)
          Text(
            helperText!,
            style: t.caption.copyWith(color: c.textSecondary),
          ),
      ],
    );
  }
}
