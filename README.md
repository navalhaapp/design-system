# ds_kit

Design system em Flutter: tokens, tema light/dark e componentes reutilizáveis.

## Instalação

```yaml
dependencies:
  ds_kit:
    git:
      url: https://github.com/navalhaapp/design-system.git
      ref: v0.1.0
```

Requer Flutter >= 3.32.

## Uso

```dart
import 'package:ds_kit/ds_kit.dart';

MaterialApp(
  theme: DsTheme.light(),
  darkTheme: DsTheme.dark(),
  themeMode: ThemeMode.system,
  home: const HomePage(),
);
```

```dart
Column(
  spacing: DsSpacing.md,
  children: [
    Text('Login', style: context.dsText.headline),
    const DsTextField(label: 'E-mail', hint: 'voce@exemplo.com'),
    DsButton(label: 'Entrar', expand: true, onPressed: () {}),
    const DsBadge(label: 'Pago', tone: DsBadgeTone.success),
  ],
);
```

## O que tem

| Camada | Conteúdo |
| --- | --- |
| Tokens | `DsPalette`, `DsSpacing`, `DsRadius`, `DsShadows` |
| Tema | `DsColors`, `DsTextStyles` (ThemeExtensions), `DsTheme`, `context.dsColors` / `context.dsText` |
| Componentes | `DsButton`, `DsTextField`, `DsCard`, `DsBadge` |

## Customização (white-label)

```dart
DsTheme.light(
  colors: DsColors.light.copyWith(primary: const Color(0xFF00897B)),
  text: DsTextStyles.standard(fontFamily: 'Inter'),
);
```
