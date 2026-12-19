import 'package:material_ui/material_ui.dart';

import '../inspector/token_inspector.dart';
import '../theme/neo_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.dark, required this.onDarkChanged});

  final bool dark;
  final ValueChanged<bool> onDarkChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final inspector = TokenInspector.of(context);
    return ListView(
      padding: EdgeInsets.all(t.space6),
      children: [
        Text('Settings', style: t.typographyDisplay.copyWith(color: t.textPrimary)),
        SizedBox(height: t.space6),
        _Row(
          icon: Icons.dark_mode_outlined,
          title: 'Dark mode',
          subtitle: 'Switches every token to the dark set',
          value: dark,
          onChanged: onDarkChanged,
        ),
        SizedBox(height: t.space3),
        _Row(
          icon: Icons.data_object,
          title: 'Token inspector',
          subtitle: 'Long-press any outlined component to see its tokens',
          value: inspector.value,
          onChanged: (v) => inspector.value = v,
        ),
        SizedBox(height: t.space3),
        const _Row(icon: Icons.watch_outlined, title: 'Neo 1', subtitle: 'Connected · 82% battery'),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.icon, required this.title, required this.subtitle, this.value, this.onChanged});

  final IconData icon;
  final String title;
  final String subtitle;
  final bool? value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return TokenTag(
      label: 'Settings row',
      tokens: const [
        NeoTokenNames.cardBg,
        NeoTokenNames.cardBorder,
        NeoTokenNames.cardRadius,
        NeoTokenNames.cardPadding,
        NeoTokenNames.brandPrimary,
        NeoTokenNames.typographyLabel,
      ],
      child: Container(
        padding: EdgeInsets.all(t.cardPadding),
        decoration: BoxDecoration(
          color: t.cardBg,
          border: Border.all(color: t.cardBorder),
          borderRadius: BorderRadius.circular(t.cardRadius),
        ),
        child: Row(
          children: [
            Icon(icon, size: t.space6, color: t.textPrimary),
            SizedBox(width: t.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: t.typographyLabel.copyWith(color: t.textPrimary)),
                  Text(subtitle, style: t.typographyCaption.copyWith(color: t.textSecondary)),
                ],
              ),
            ),
            if (value != null) Switch(value: value!, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
