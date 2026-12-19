import 'package:material_ui/material_ui.dart';

import 'tokens.g.dart';

export 'tokens.g.dart';

/// `context.tokens.cardRadius` reads better than
/// `Theme.of(context).extension<NeoTokens>()!.cardRadius`.
extension NeoTokensContext on BuildContext {
  NeoTokens get tokens => Theme.of(this).extension<NeoTokens>()!;
}

/// Material's own theme is derived from the tokens too, so stock widgets
/// (switches, text fields, scrollbars) follow the same values.
ThemeData buildNeoTheme(NeoTokens t, Brightness brightness) {
  final scheme = ColorScheme(
    brightness: brightness,
    primary: t.brandPrimary,
    onPrimary: t.textOnBrand,
    secondary: t.stateAgentWorking,
    onSecondary: t.textOnBrand,
    error: t.stateError,
    onError: t.surfaceRaised,
    surface: t.surfaceDefault,
    onSurface: t.textPrimary,
    onSurfaceVariant: t.textSecondary,
    outline: t.borderSubtle,
    outlineVariant: t.borderSubtle,
    surfaceContainerHighest: t.surfaceSunken,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: t.surfaceDefault,
    fontFamily: t.typographyBody.fontFamily,
    textTheme: TextTheme(
      displaySmall: t.typographyDisplay,
      titleLarge: t.typographyTitle,
      titleMedium: t.typographyTitle,
      bodyLarge: t.typographyBody,
      bodyMedium: t.typographyBody,
      labelLarge: t.typographyLabel,
      bodySmall: t.typographyCaption,
    ).apply(bodyColor: t.textPrimary, displayColor: t.textPrimary),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? t.textOnBrand : t.textSecondary,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? t.brandPrimary : t.surfaceSunken,
      ),
      trackOutlineColor: WidgetStatePropertyAll(t.borderSubtle),
    ),
    dividerColor: t.borderSubtle,
    extensions: [t],
  );
}
