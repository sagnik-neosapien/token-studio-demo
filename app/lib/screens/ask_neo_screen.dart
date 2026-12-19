import 'package:material_ui/material_ui.dart';

import '../inspector/token_inspector.dart';
import '../theme/neo_theme.dart';
import '../widgets/components.dart';

class AskNeoScreen extends StatelessWidget {
  const AskNeoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(t.space6),
            children: [
              Text('Ask Neo', style: t.typographyDisplay.copyWith(color: t.textPrimary)),
              SizedBox(height: t.space6),
              const _Bubble(text: 'What did I promise Dad today?', mine: true),
              SizedBox(height: t.space3),
              const _Bubble(text: 'You said you would send him the Goa trip photos by Sunday.', mine: false),
              SizedBox(height: t.space3),
              const _Bubble(text: 'Can you make an album of them?', mine: true),
              SizedBox(height: t.space4),
              const Align(
                alignment: Alignment.centerLeft,
                child: AgentStatusChip(label: 'Neo is gathering your Goa photos…'),
              ),
            ],
          ),
        ),
        Padding(padding: EdgeInsets.all(t.space4), child: const _InputPill()),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.text, required this.mine});

  final String text;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: TokenTag(
        label: mine ? 'Your message' : 'Neo reply',
        tokens: mine
            ? const [
                NeoTokenNames.brandPrimary,
                NeoTokenNames.textOnBrand,
                NeoTokenNames.radius4,
                NeoTokenNames.typographyBody,
              ]
            : const [
                NeoTokenNames.cardBg,
                NeoTokenNames.cardBorder,
                NeoTokenNames.textPrimary,
                NeoTokenNames.radius4,
                NeoTokenNames.typographyBody,
              ],
        child: Container(
          constraints: BoxConstraints(maxWidth: t.navWidth + t.space12 * 2),
          padding: EdgeInsets.symmetric(horizontal: t.space4, vertical: t.space3),
          decoration: BoxDecoration(
            color: mine ? t.brandPrimary : t.cardBg,
            border: mine ? null : Border.all(color: t.cardBorder),
            borderRadius: BorderRadius.circular(t.radius4),
          ),
          child: Text(text, style: t.typographyBody.copyWith(color: mine ? t.textOnBrand : t.textPrimary)),
        ),
      ),
    );
  }
}

class _InputPill extends StatelessWidget {
  const _InputPill();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return TokenTag(
      label: 'Input pill',
      tokens: const [
        NeoTokenNames.surfaceRaised,
        NeoTokenNames.borderSubtle,
        NeoTokenNames.radiusFull,
        NeoTokenNames.textSecondary,
        NeoTokenNames.buttonPrimaryBg,
      ],
      child: Container(
        padding: EdgeInsets.only(left: t.space5, right: t.space1, top: t.space1, bottom: t.space1),
        decoration: BoxDecoration(
          color: t.surfaceRaised,
          border: Border.all(color: t.borderSubtle),
          borderRadius: BorderRadius.circular(t.radiusFull),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text('Ask about your day', style: t.typographyBody.copyWith(color: t.textSecondary)),
            ),
            Container(
              padding: EdgeInsets.all(t.space3),
              decoration: BoxDecoration(color: t.buttonPrimaryBg, shape: BoxShape.circle),
              child: Icon(Icons.arrow_upward, size: t.space5, color: t.buttonPrimaryText),
            ),
          ],
        ),
      ),
    );
  }
}
