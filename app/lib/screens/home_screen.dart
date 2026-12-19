import 'package:material_ui/material_ui.dart';

import '../theme/neo_theme.dart';
import '../widgets/components.dart';

/// Invented sample content for the demo. No real user data.
const sampleMemories = [
  (
    title: 'Standup with the app team',
    time: '10:30 AM',
    summary: 'Agreed to ship the dark mode build to beta on Thursday.',
  ),
  (title: 'Lunch at the corner café', time: '1:15 PM', summary: 'Tried the pesarattu. Bring Sam next time.'),
  (title: 'Call with Dad', time: '7:40 PM', summary: 'He wants the Goa trip photos by Sunday.'),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onAsk});

  final VoidCallback onAsk;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return ListView(
      padding: EdgeInsets.all(t.space6),
      children: [
        Text('Saturday, 19 December', style: t.typographyCaption.copyWith(color: t.textSecondary)),
        SizedBox(height: t.space1),
        Text('Good evening, Ria', style: t.typographyDisplay.copyWith(color: t.textPrimary)),
        SizedBox(height: t.space8),
        const SectionTitle("Today's memories"),
        for (final m in sampleMemories) ...[
          MemoryCard(title: m.title, time: m.time, summary: m.summary),
          SizedBox(height: t.space3),
        ],
        SizedBox(height: t.space5),
        Center(
          child: PrimaryButton(label: 'Ask Neo about today', icon: Icons.auto_awesome, onPressed: onAsk),
        ),
      ],
    );
  }
}
