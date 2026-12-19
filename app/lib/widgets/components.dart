import 'package:material_ui/material_ui.dart';

import '../inspector/token_inspector.dart';
import '../theme/neo_theme.dart';

class MemoryCard extends StatelessWidget {
  const MemoryCard({super.key, required this.title, required this.time, required this.summary});

  final String title;
  final String time;
  final String summary;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return TokenTag(
      label: 'Memory card',
      tokens: const [
        NeoTokenNames.cardBg,
        NeoTokenNames.cardBorder,
        NeoTokenNames.cardRadius,
        NeoTokenNames.cardPadding,
        NeoTokenNames.shadowRaised,
        NeoTokenNames.typographyLabel,
        NeoTokenNames.textPrimary,
        NeoTokenNames.textSecondary,
      ],
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(t.cardPadding),
        decoration: BoxDecoration(
          color: t.cardBg,
          borderRadius: BorderRadius.circular(t.cardRadius),
          border: Border.all(color: t.cardBorder),
          boxShadow: t.shadowRaised,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: t.typographyLabel.copyWith(color: t.textPrimary)),
                ),
                Text(time, style: t.typographyCaption.copyWith(color: t.textSecondary)),
              ],
            ),
            SizedBox(height: t.space1),
            Text(summary, style: t.typographyBody.copyWith(color: t.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, this.icon, required this.onPressed});

  final String label;
  final IconData? icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return TokenTag(
      label: 'Primary button',
      tokens: const [
        NeoTokenNames.buttonPrimaryBg,
        NeoTokenNames.buttonPrimaryText,
        NeoTokenNames.radiusFull,
        NeoTokenNames.typographyLabel,
        NeoTokenNames.space4,
      ],
      child: Material(
        color: t.buttonPrimaryBg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onPressed,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: t.space6, vertical: t.space4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: t.space5, color: t.buttonPrimaryText),
                  SizedBox(width: t.space2),
                ],
                Text(label, style: t.typographyLabel.copyWith(color: t.buttonPrimaryText)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Neo is working" chip: a dot in state.agent.working on a chip surface.
class AgentStatusChip extends StatelessWidget {
  const AgentStatusChip({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return TokenTag(
      label: 'Agent status chip',
      tokens: const [
        NeoTokenNames.chipBg,
        NeoTokenNames.chipText,
        NeoTokenNames.stateAgentWorking,
        NeoTokenNames.radiusFull,
        NeoTokenNames.typographyCaption,
      ],
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: t.space3, vertical: t.space2),
        decoration: BoxDecoration(color: t.chipBg, borderRadius: BorderRadius.circular(t.radiusFull)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: t.space2,
              height: t.space2,
              decoration: BoxDecoration(color: t.stateAgentWorking, shape: BoxShape.circle),
            ),
            SizedBox(width: t.space2),
            Text(label, style: t.typographyCaption.copyWith(color: t.chipText)),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Padding(
      padding: EdgeInsets.only(bottom: t.space3),
      child: Text(text, style: t.typographyTitle.copyWith(color: t.textPrimary)),
    );
  }
}

class NavItem {
  const NavItem(this.label, this.icon);
  final String label;
  final IconData icon;
}

/// Bottom bar on phones, side nav (nav.width) on wide screens.
class NeoNav extends StatelessWidget {
  const NeoNav({
    super.key,
    required this.items,
    required this.selected,
    required this.onSelect,
    required this.vertical,
  });

  final List<NavItem> items;
  final int selected;
  final ValueChanged<int> onSelect;
  final bool vertical;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final buttons = [
      for (var i = 0; i < items.length; i++)
        _NavButton(item: items[i], selected: i == selected, onTap: () => onSelect(i), expand: !vertical),
    ];
    return TokenTag(
      label: vertical ? 'Side nav' : 'Bottom nav',
      tokens: [
        NeoTokenNames.surfaceRaised,
        NeoTokenNames.borderSubtle,
        NeoTokenNames.brandPrimary,
        NeoTokenNames.textSecondary,
        if (vertical) NeoTokenNames.navWidth,
      ],
      child: Container(
        width: vertical ? t.navWidth : null,
        decoration: BoxDecoration(
          color: t.surfaceRaised,
          border: vertical
              ? Border(right: BorderSide(color: t.borderSubtle))
              : Border(top: BorderSide(color: t.borderSubtle)),
        ),
        padding: EdgeInsets.all(t.space2),
        child: SafeArea(
          top: vertical,
          child: vertical
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(t.space3),
                      child: Text('neo', style: t.typographyDisplay.copyWith(color: t.textPrimary)),
                    ),
                    SizedBox(height: t.space4),
                    ...buttons,
                  ],
                )
              : Row(children: buttons),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({required this.item, required this.selected, required this.onTap, required this.expand});

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final color = selected ? t.textPrimary : t.textSecondary;
    final pill = Container(
      padding: EdgeInsets.symmetric(horizontal: t.space4, vertical: t.space1),
      decoration: BoxDecoration(
        color: selected ? t.brandPrimary : null,
        borderRadius: BorderRadius.circular(t.radiusFull),
      ),
      child: Icon(item.icon, size: t.space6, color: selected ? t.textOnBrand : color),
    );
    final label = Text(item.label, style: t.typographyCaption.copyWith(color: color));
    final content = expand
        ? Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              pill,
              SizedBox(height: t.space1),
              label,
            ],
          )
        : Row(
            children: [
              pill,
              SizedBox(width: t.space3),
              label,
            ],
          );
    final button = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(t.radius2),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: t.space2),
        child: content,
      ),
    );
    return expand ? Expanded(child: button) : button;
  }
}
