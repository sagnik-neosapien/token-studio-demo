import 'package:material_ui/material_ui.dart';

import '../theme/neo_theme.dart';

/// Holds whether the token inspector is on. When it is, every [TokenTag]
/// draws an outline and long-pressing it lists the tokens it uses.
class TokenInspector extends InheritedNotifier<ValueNotifier<bool>> {
  const TokenInspector({super.key, required ValueNotifier<bool> enabled, required super.child})
    : super(notifier: enabled);

  static ValueNotifier<bool> of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<TokenInspector>()!.notifier!;
}

/// Marks a component with the token names it is built from.
class TokenTag extends StatelessWidget {
  const TokenTag({super.key, required this.label, required this.tokens, required this.child});

  final String label;
  final List<String> tokens;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final on = TokenInspector.of(context).value;
    if (!on) return child;
    final t = context.tokens;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: () => showTokenSheet(context, label, tokens),
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          border: Border.all(color: t.stateAgentWorking, width: t.space1 / 2),
          borderRadius: BorderRadius.circular(t.radius1),
        ),
        child: child,
      ),
    );
  }
}

Future<void> showTokenSheet(BuildContext context, String label, List<String> tokens) {
  final t = context.tokens;
  final dark = Theme.of(context).brightness == Brightness.dark;
  final refs = dark ? NeoTokenRefs.dark : NeoTokenRefs.light;
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: t.surfaceRaised,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(t.radius4))),
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(t.space6),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: t.typographyTitle.copyWith(color: t.textPrimary)),
              SizedBox(height: t.space1),
              Text(
                '${dark ? 'Dark' : 'Light'} mode · ${tokens.length} tokens',
                style: t.typographyCaption.copyWith(color: t.textSecondary),
              ),
              SizedBox(height: t.space4),
              for (final name in tokens)
                TokenRow(name: name, reference: refs[name] ?? '', value: t.values[name]),
            ],
          ),
        ),
      ),
    ),
  );
}

class TokenRow extends StatelessWidget {
  const TokenRow({super.key, required this.name, required this.reference, required this.value});

  final String name;
  final String reference;
  final Object? value;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final v = value;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: t.space2),
      child: Row(
        children: [
          if (v is Color)
            Container(
              width: t.space6,
              height: t.space6,
              decoration: BoxDecoration(
                color: v,
                borderRadius: BorderRadius.circular(t.radius1),
                border: Border.all(color: t.borderSubtle),
              ),
            )
          else
            SizedBox(width: t.space6),
          SizedBox(width: t.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: t.typographyLabel.copyWith(color: t.textPrimary)),
                Text(reference, style: t.typographyCaption.copyWith(color: t.textSecondary)),
              ],
            ),
          ),
          SizedBox(width: t.space2),
          Text(describe(v), style: t.typographyCaption.copyWith(color: t.textSecondary)),
        ],
      ),
    );
  }

  static String describe(Object? v) {
    if (v is Color) {
      final hex = v.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase();
      return '#$hex';
    }
    if (v is double) return v == v.roundToDouble() ? '${v.toInt()}' : '$v';
    if (v is TextStyle) return '${v.fontSize?.toInt()}/${v.height} w${v.fontWeight?.value}';
    if (v is List<BoxShadow>) {
      return v.map((s) => 'y${s.offset.dy.toInt()} blur ${s.blurRadius.toInt()}').join(', ');
    }
    return '$v';
  }
}

/// The small button that turns the inspector on and off.
class InspectorToggle extends StatelessWidget {
  const InspectorToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final enabled = TokenInspector.of(context);
    final on = enabled.value;
    return Material(
      color: on ? t.stateAgentWorking : t.surfaceRaised,
      shape: StadiumBorder(side: BorderSide(color: t.borderSubtle)),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => enabled.value = !on,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: t.space3, vertical: t.space2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.data_object, size: t.space4, color: on ? t.textOnBrand : t.textPrimary),
              SizedBox(width: t.space1),
              Text(
                on ? 'Tokens on' : 'Tokens',
                style: t.typographyLabel.copyWith(color: on ? t.textOnBrand : t.textPrimary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
