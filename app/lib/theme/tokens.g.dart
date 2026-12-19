// GENERATED FILE. Do not edit. Source: tokens/ (run `npm run tokens`)
// Built by build/build.mjs with Style Dictionary and @tokens-studio/sd-transforms.
// ignore_for_file: lines_longer_than_80_chars, constant_identifier_names

import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Every token path, so widgets can say which token they use.
abstract final class NeoTokenNames {
  static const space1 = 'space.1';
  static const space2 = 'space.2';
  static const space3 = 'space.3';
  static const space4 = 'space.4';
  static const space5 = 'space.5';
  static const space6 = 'space.6';
  static const space8 = 'space.8';
  static const space10 = 'space.10';
  static const space12 = 'space.12';
  static const spaceBase = 'space.base';
  static const radius1 = 'radius.1';
  static const radius2 = 'radius.2';
  static const radius3 = 'radius.3';
  static const radius4 = 'radius.4';
  static const radiusFull = 'radius.full';
  static const typographyDisplay = 'typography.display';
  static const typographyTitle = 'typography.title';
  static const typographyBody = 'typography.body';
  static const typographyLabel = 'typography.label';
  static const typographyCaption = 'typography.caption';
  static const shadowRaised = 'shadow.raised';
  static const textPrimary = 'text.primary';
  static const textSecondary = 'text.secondary';
  static const textOnBrand = 'text.onBrand';
  static const surfaceDefault = 'surface.default';
  static const surfaceRaised = 'surface.raised';
  static const surfaceSunken = 'surface.sunken';
  static const brandPrimary = 'brand.primary';
  static const borderSubtle = 'border.subtle';
  static const stateAgentWorking = 'state.agent.working';
  static const stateSuccess = 'state.success';
  static const stateError = 'state.error';
  static const buttonPrimaryBg = 'button.primary.bg';
  static const buttonPrimaryText = 'button.primary.text';
  static const cardBg = 'card.bg';
  static const cardBorder = 'card.border';
  static const cardRadius = 'card.radius';
  static const cardPadding = 'card.padding';
  static const chipBg = 'chip.bg';
  static const chipText = 'chip.text';
  static const navWidth = 'nav.width';
}

/// What each token references in tokens/, per theme. Shown by the token inspector.
abstract final class NeoTokenRefs {
  static const Map<String, String> light = {
    'space.1': '{space.base}',
    'space.2': '{space.base} * 2',
    'space.3': '{space.base} * 3',
    'space.4': '{space.base} * 4',
    'space.5': '{space.base} * 5',
    'space.6': '{space.base} * 6',
    'space.8': '{space.base} * 8',
    'space.10': '{space.base} * 10',
    'space.12': '{space.base} * 12',
    'space.base': '4',
    'radius.1': '4',
    'radius.2': '8',
    'radius.3': '12',
    'radius.4': '20',
    'radius.full': '999',
    'typography.display': '{font.family.base} · {font.weight.semibold} · {font.size.xl} · {font.lineHeight.tight}',
    'typography.title': '{font.family.base} · {font.weight.semibold} · {font.size.lg} · {font.lineHeight.tight}',
    'typography.body': '{font.family.base} · {font.weight.regular} · {font.size.md} · {font.lineHeight.normal}',
    'typography.label': '{font.family.base} · {font.weight.medium} · {font.size.sm} · {font.lineHeight.normal}',
    'typography.caption': '{font.family.base} · {font.weight.regular} · {font.size.xs} · {font.lineHeight.normal}',
    'shadow.raised': '0 4 16 0 #0A0A0A1F',
    'text.primary': '{color.neutral.950}',
    'text.secondary': '{color.neutral.600}',
    'text.onBrand': '{color.neutral.950}',
    'surface.default': '{color.neutral.50}',
    'surface.raised': '{color.neutral.0}',
    'surface.sunken': '{color.neutral.100}',
    'brand.primary': '{color.green.500}',
    'border.subtle': '{color.neutral.200}',
    'state.agent.working': '{color.blue.400}',
    'state.success': '{color.green.600}',
    'state.error': '{color.red.600}',
    'button.primary.bg': '{brand.primary}',
    'button.primary.text': '{text.onBrand}',
    'card.bg': '{surface.raised}',
    'card.border': '{border.subtle}',
    'card.radius': '{radius.3}',
    'card.padding': '{space.4}',
    'chip.bg': '{surface.sunken}',
    'chip.text': '{text.primary}',
    'nav.width': '{space.12} * 5',
  };
  static const Map<String, String> dark = {
    'space.1': '{space.base}',
    'space.2': '{space.base} * 2',
    'space.3': '{space.base} * 3',
    'space.4': '{space.base} * 4',
    'space.5': '{space.base} * 5',
    'space.6': '{space.base} * 6',
    'space.8': '{space.base} * 8',
    'space.10': '{space.base} * 10',
    'space.12': '{space.base} * 12',
    'space.base': '4',
    'radius.1': '4',
    'radius.2': '8',
    'radius.3': '12',
    'radius.4': '20',
    'radius.full': '999',
    'typography.display': '{font.family.base} · {font.weight.semibold} · {font.size.xl} · {font.lineHeight.tight}',
    'typography.title': '{font.family.base} · {font.weight.semibold} · {font.size.lg} · {font.lineHeight.tight}',
    'typography.body': '{font.family.base} · {font.weight.regular} · {font.size.md} · {font.lineHeight.normal}',
    'typography.label': '{font.family.base} · {font.weight.medium} · {font.size.sm} · {font.lineHeight.normal}',
    'typography.caption': '{font.family.base} · {font.weight.regular} · {font.size.xs} · {font.lineHeight.normal}',
    'shadow.raised': '0 4 16 0 #0A0A0A1F',
    'text.primary': '{color.neutral.50}',
    'text.secondary': '{color.neutral.400}',
    'text.onBrand': '{color.neutral.950}',
    'surface.default': '{color.neutral.950}',
    'surface.raised': '{color.neutral.900}',
    'surface.sunken': '{color.neutral.800}',
    'brand.primary': '{color.green.500}',
    'border.subtle': '{color.neutral.800}',
    'state.agent.working': '{color.blue.400}',
    'state.success': '{color.green.500}',
    'state.error': '{color.red.400}',
    'button.primary.bg': '{brand.primary}',
    'button.primary.text': '{text.onBrand}',
    'card.bg': '{surface.raised}',
    'card.border': '{border.subtle}',
    'card.radius': '{radius.3}',
    'card.padding': '{space.4}',
    'chip.bg': '{surface.sunken}',
    'chip.text': '{text.primary}',
    'nav.width': '{space.12} * 5',
  };
}

@immutable
class NeoTokens extends ThemeExtension<NeoTokens> {
  const NeoTokens({
    required this.space1,
    required this.space2,
    required this.space3,
    required this.space4,
    required this.space5,
    required this.space6,
    required this.space8,
    required this.space10,
    required this.space12,
    required this.spaceBase,
    required this.radius1,
    required this.radius2,
    required this.radius3,
    required this.radius4,
    required this.radiusFull,
    required this.typographyDisplay,
    required this.typographyTitle,
    required this.typographyBody,
    required this.typographyLabel,
    required this.typographyCaption,
    required this.shadowRaised,
    required this.textPrimary,
    required this.textSecondary,
    required this.textOnBrand,
    required this.surfaceDefault,
    required this.surfaceRaised,
    required this.surfaceSunken,
    required this.brandPrimary,
    required this.borderSubtle,
    required this.stateAgentWorking,
    required this.stateSuccess,
    required this.stateError,
    required this.buttonPrimaryBg,
    required this.buttonPrimaryText,
    required this.cardBg,
    required this.cardBorder,
    required this.cardRadius,
    required this.cardPadding,
    required this.chipBg,
    required this.chipText,
    required this.navWidth,
  });

  /// `space.1`
  final double space1;
  /// `space.2`
  final double space2;
  /// `space.3`
  final double space3;
  /// `space.4`
  final double space4;
  /// `space.5`
  final double space5;
  /// `space.6`
  final double space6;
  /// `space.8`
  final double space8;
  /// `space.10`
  final double space10;
  /// `space.12`
  final double space12;
  /// `space.base`: 4px grid. Every other step is a multiple of this.
  final double spaceBase;
  /// `radius.1`
  final double radius1;
  /// `radius.2`
  final double radius2;
  /// `radius.3`
  final double radius3;
  /// `radius.4`
  final double radius4;
  /// `radius.full`: Pills and round buttons
  final double radiusFull;
  /// `typography.display`
  final TextStyle typographyDisplay;
  /// `typography.title`
  final TextStyle typographyTitle;
  /// `typography.body`
  final TextStyle typographyBody;
  /// `typography.label`
  final TextStyle typographyLabel;
  /// `typography.caption`
  final TextStyle typographyCaption;
  /// `shadow.raised`
  final List<BoxShadow> shadowRaised;
  /// `text.primary`
  final Color textPrimary;
  /// `text.secondary`
  final Color textSecondary;
  /// `text.onBrand`: Text on brand.primary
  final Color textOnBrand;
  /// `surface.default`
  final Color surfaceDefault;
  /// `surface.raised`
  final Color surfaceRaised;
  /// `surface.sunken`
  final Color surfaceSunken;
  /// `brand.primary`
  final Color brandPrimary;
  /// `border.subtle`
  final Color borderSubtle;
  /// `state.agent.working`
  final Color stateAgentWorking;
  /// `state.success`
  final Color stateSuccess;
  /// `state.error`
  final Color stateError;
  /// `button.primary.bg`
  final Color buttonPrimaryBg;
  /// `button.primary.text`
  final Color buttonPrimaryText;
  /// `card.bg`
  final Color cardBg;
  /// `card.border`
  final Color cardBorder;
  /// `card.radius`
  final double cardRadius;
  /// `card.padding`
  final double cardPadding;
  /// `chip.bg`
  final Color chipBg;
  /// `chip.text`
  final Color chipText;
  /// `nav.width`: Side nav width on desktop and web
  final double navWidth;

  static const light = NeoTokens(
    space1: 4.0,
    space2: 8.0,
    space3: 12.0,
    space4: 16.0,
    space5: 20.0,
    space6: 24.0,
    space8: 32.0,
    space10: 40.0,
    space12: 48.0,
    spaceBase: 4.0,
    radius1: 4.0,
    radius2: 8.0,
    radius3: 12.0,
    radius4: 20.0,
    radiusFull: 999.0,
    typographyDisplay: TextStyle(fontFamily: 'Work Sans', fontSize: 28.0, fontWeight: FontWeight.w600, height: 1.2),
    typographyTitle: TextStyle(fontFamily: 'Work Sans', fontSize: 20.0, fontWeight: FontWeight.w600, height: 1.2),
    typographyBody: TextStyle(fontFamily: 'Work Sans', fontSize: 16.0, fontWeight: FontWeight.w400, height: 1.4),
    typographyLabel: TextStyle(fontFamily: 'Work Sans', fontSize: 14.0, fontWeight: FontWeight.w500, height: 1.4),
    typographyCaption: TextStyle(fontFamily: 'Work Sans', fontSize: 12.0, fontWeight: FontWeight.w400, height: 1.4),
    shadowRaised: [BoxShadow(color: Color(0x1F0A0A0A), offset: Offset(0.0, 4.0), blurRadius: 16.0, spreadRadius: 0.0)],
    textPrimary: Color(0xFF0A0A0A),
    textSecondary: Color(0xFF585853),
    textOnBrand: Color(0xFF0A0A0A),
    surfaceDefault: Color(0xFFF7F7F5),
    surfaceRaised: Color(0xFFFFFFFF),
    surfaceSunken: Color(0xFFEDEDEA),
    brandPrimary: Color(0xFF00F1A0),
    borderSubtle: Color(0xFFDCDCD7),
    stateAgentWorking: Color(0xFF4DA3FF),
    stateSuccess: Color(0xFF00A86B),
    stateError: Color(0xFFD63A3A),
    buttonPrimaryBg: Color(0xFF00F1A0),
    buttonPrimaryText: Color(0xFF0A0A0A),
    cardBg: Color(0xFFFFFFFF),
    cardBorder: Color(0xFFDCDCD7),
    cardRadius: 12.0,
    cardPadding: 16.0,
    chipBg: Color(0xFFEDEDEA),
    chipText: Color(0xFF0A0A0A),
    navWidth: 240.0,
  );

  static const dark = NeoTokens(
    space1: 4.0,
    space2: 8.0,
    space3: 12.0,
    space4: 16.0,
    space5: 20.0,
    space6: 24.0,
    space8: 32.0,
    space10: 40.0,
    space12: 48.0,
    spaceBase: 4.0,
    radius1: 4.0,
    radius2: 8.0,
    radius3: 12.0,
    radius4: 20.0,
    radiusFull: 999.0,
    typographyDisplay: TextStyle(fontFamily: 'Work Sans', fontSize: 28.0, fontWeight: FontWeight.w600, height: 1.2),
    typographyTitle: TextStyle(fontFamily: 'Work Sans', fontSize: 20.0, fontWeight: FontWeight.w600, height: 1.2),
    typographyBody: TextStyle(fontFamily: 'Work Sans', fontSize: 16.0, fontWeight: FontWeight.w400, height: 1.4),
    typographyLabel: TextStyle(fontFamily: 'Work Sans', fontSize: 14.0, fontWeight: FontWeight.w500, height: 1.4),
    typographyCaption: TextStyle(fontFamily: 'Work Sans', fontSize: 12.0, fontWeight: FontWeight.w400, height: 1.4),
    shadowRaised: [BoxShadow(color: Color(0x1F0A0A0A), offset: Offset(0.0, 4.0), blurRadius: 16.0, spreadRadius: 0.0)],
    textPrimary: Color(0xFFF7F7F5),
    textSecondary: Color(0xFF9A9A94),
    textOnBrand: Color(0xFF0A0A0A),
    surfaceDefault: Color(0xFF0A0A0A),
    surfaceRaised: Color(0xFF171716),
    surfaceSunken: Color(0xFF262624),
    brandPrimary: Color(0xFF00F1A0),
    borderSubtle: Color(0xFF262624),
    stateAgentWorking: Color(0xFF4DA3FF),
    stateSuccess: Color(0xFF00F1A0),
    stateError: Color(0xFFFF6B6B),
    buttonPrimaryBg: Color(0xFF00F1A0),
    buttonPrimaryText: Color(0xFF0A0A0A),
    cardBg: Color(0xFF171716),
    cardBorder: Color(0xFF262624),
    cardRadius: 12.0,
    cardPadding: 16.0,
    chipBg: Color(0xFF262624),
    chipText: Color(0xFFF7F7F5),
    navWidth: 240.0,
  );

  /// Every token value keyed by its path, for the token inspector.
  Map<String, Object> get values => {
        NeoTokenNames.space1: space1,
        NeoTokenNames.space2: space2,
        NeoTokenNames.space3: space3,
        NeoTokenNames.space4: space4,
        NeoTokenNames.space5: space5,
        NeoTokenNames.space6: space6,
        NeoTokenNames.space8: space8,
        NeoTokenNames.space10: space10,
        NeoTokenNames.space12: space12,
        NeoTokenNames.spaceBase: spaceBase,
        NeoTokenNames.radius1: radius1,
        NeoTokenNames.radius2: radius2,
        NeoTokenNames.radius3: radius3,
        NeoTokenNames.radius4: radius4,
        NeoTokenNames.radiusFull: radiusFull,
        NeoTokenNames.typographyDisplay: typographyDisplay,
        NeoTokenNames.typographyTitle: typographyTitle,
        NeoTokenNames.typographyBody: typographyBody,
        NeoTokenNames.typographyLabel: typographyLabel,
        NeoTokenNames.typographyCaption: typographyCaption,
        NeoTokenNames.shadowRaised: shadowRaised,
        NeoTokenNames.textPrimary: textPrimary,
        NeoTokenNames.textSecondary: textSecondary,
        NeoTokenNames.textOnBrand: textOnBrand,
        NeoTokenNames.surfaceDefault: surfaceDefault,
        NeoTokenNames.surfaceRaised: surfaceRaised,
        NeoTokenNames.surfaceSunken: surfaceSunken,
        NeoTokenNames.brandPrimary: brandPrimary,
        NeoTokenNames.borderSubtle: borderSubtle,
        NeoTokenNames.stateAgentWorking: stateAgentWorking,
        NeoTokenNames.stateSuccess: stateSuccess,
        NeoTokenNames.stateError: stateError,
        NeoTokenNames.buttonPrimaryBg: buttonPrimaryBg,
        NeoTokenNames.buttonPrimaryText: buttonPrimaryText,
        NeoTokenNames.cardBg: cardBg,
        NeoTokenNames.cardBorder: cardBorder,
        NeoTokenNames.cardRadius: cardRadius,
        NeoTokenNames.cardPadding: cardPadding,
        NeoTokenNames.chipBg: chipBg,
        NeoTokenNames.chipText: chipText,
        NeoTokenNames.navWidth: navWidth,
      };

  @override
  NeoTokens copyWith({
    double? space1,
    double? space2,
    double? space3,
    double? space4,
    double? space5,
    double? space6,
    double? space8,
    double? space10,
    double? space12,
    double? spaceBase,
    double? radius1,
    double? radius2,
    double? radius3,
    double? radius4,
    double? radiusFull,
    TextStyle? typographyDisplay,
    TextStyle? typographyTitle,
    TextStyle? typographyBody,
    TextStyle? typographyLabel,
    TextStyle? typographyCaption,
    List<BoxShadow>? shadowRaised,
    Color? textPrimary,
    Color? textSecondary,
    Color? textOnBrand,
    Color? surfaceDefault,
    Color? surfaceRaised,
    Color? surfaceSunken,
    Color? brandPrimary,
    Color? borderSubtle,
    Color? stateAgentWorking,
    Color? stateSuccess,
    Color? stateError,
    Color? buttonPrimaryBg,
    Color? buttonPrimaryText,
    Color? cardBg,
    Color? cardBorder,
    double? cardRadius,
    double? cardPadding,
    Color? chipBg,
    Color? chipText,
    double? navWidth,
  }) {
    return NeoTokens(
      space1: space1 ?? this.space1,
      space2: space2 ?? this.space2,
      space3: space3 ?? this.space3,
      space4: space4 ?? this.space4,
      space5: space5 ?? this.space5,
      space6: space6 ?? this.space6,
      space8: space8 ?? this.space8,
      space10: space10 ?? this.space10,
      space12: space12 ?? this.space12,
      spaceBase: spaceBase ?? this.spaceBase,
      radius1: radius1 ?? this.radius1,
      radius2: radius2 ?? this.radius2,
      radius3: radius3 ?? this.radius3,
      radius4: radius4 ?? this.radius4,
      radiusFull: radiusFull ?? this.radiusFull,
      typographyDisplay: typographyDisplay ?? this.typographyDisplay,
      typographyTitle: typographyTitle ?? this.typographyTitle,
      typographyBody: typographyBody ?? this.typographyBody,
      typographyLabel: typographyLabel ?? this.typographyLabel,
      typographyCaption: typographyCaption ?? this.typographyCaption,
      shadowRaised: shadowRaised ?? this.shadowRaised,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textOnBrand: textOnBrand ?? this.textOnBrand,
      surfaceDefault: surfaceDefault ?? this.surfaceDefault,
      surfaceRaised: surfaceRaised ?? this.surfaceRaised,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
      brandPrimary: brandPrimary ?? this.brandPrimary,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      stateAgentWorking: stateAgentWorking ?? this.stateAgentWorking,
      stateSuccess: stateSuccess ?? this.stateSuccess,
      stateError: stateError ?? this.stateError,
      buttonPrimaryBg: buttonPrimaryBg ?? this.buttonPrimaryBg,
      buttonPrimaryText: buttonPrimaryText ?? this.buttonPrimaryText,
      cardBg: cardBg ?? this.cardBg,
      cardBorder: cardBorder ?? this.cardBorder,
      cardRadius: cardRadius ?? this.cardRadius,
      cardPadding: cardPadding ?? this.cardPadding,
      chipBg: chipBg ?? this.chipBg,
      chipText: chipText ?? this.chipText,
      navWidth: navWidth ?? this.navWidth,
    );
  }

  @override
  NeoTokens lerp(NeoTokens? other, double t) {
    if (other is! NeoTokens) return this;
    return NeoTokens(
      space1: lerpDouble(space1, other.space1, t)!,
      space2: lerpDouble(space2, other.space2, t)!,
      space3: lerpDouble(space3, other.space3, t)!,
      space4: lerpDouble(space4, other.space4, t)!,
      space5: lerpDouble(space5, other.space5, t)!,
      space6: lerpDouble(space6, other.space6, t)!,
      space8: lerpDouble(space8, other.space8, t)!,
      space10: lerpDouble(space10, other.space10, t)!,
      space12: lerpDouble(space12, other.space12, t)!,
      spaceBase: lerpDouble(spaceBase, other.spaceBase, t)!,
      radius1: lerpDouble(radius1, other.radius1, t)!,
      radius2: lerpDouble(radius2, other.radius2, t)!,
      radius3: lerpDouble(radius3, other.radius3, t)!,
      radius4: lerpDouble(radius4, other.radius4, t)!,
      radiusFull: lerpDouble(radiusFull, other.radiusFull, t)!,
      typographyDisplay: TextStyle.lerp(typographyDisplay, other.typographyDisplay, t)!,
      typographyTitle: TextStyle.lerp(typographyTitle, other.typographyTitle, t)!,
      typographyBody: TextStyle.lerp(typographyBody, other.typographyBody, t)!,
      typographyLabel: TextStyle.lerp(typographyLabel, other.typographyLabel, t)!,
      typographyCaption: TextStyle.lerp(typographyCaption, other.typographyCaption, t)!,
      shadowRaised: BoxShadow.lerpList(shadowRaised, other.shadowRaised, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textOnBrand: Color.lerp(textOnBrand, other.textOnBrand, t)!,
      surfaceDefault: Color.lerp(surfaceDefault, other.surfaceDefault, t)!,
      surfaceRaised: Color.lerp(surfaceRaised, other.surfaceRaised, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      stateAgentWorking: Color.lerp(stateAgentWorking, other.stateAgentWorking, t)!,
      stateSuccess: Color.lerp(stateSuccess, other.stateSuccess, t)!,
      stateError: Color.lerp(stateError, other.stateError, t)!,
      buttonPrimaryBg: Color.lerp(buttonPrimaryBg, other.buttonPrimaryBg, t)!,
      buttonPrimaryText: Color.lerp(buttonPrimaryText, other.buttonPrimaryText, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t)!,
      cardPadding: lerpDouble(cardPadding, other.cardPadding, t)!,
      chipBg: Color.lerp(chipBg, other.chipBg, t)!,
      chipText: Color.lerp(chipText, other.chipText, t)!,
      navWidth: lerpDouble(navWidth, other.navWidth, t)!,
    );
  }
}
