import 'package:material_ui/material_ui.dart';

import 'inspector/token_inspector.dart';
import 'screens/ask_neo_screen.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart';
import 'theme/neo_theme.dart';
import 'widgets/components.dart';

void main() => runApp(const NeoDemoApp());

class NeoDemoApp extends StatefulWidget {
  const NeoDemoApp({super.key, this.initialDark = false, this.initialTab = 0, this.inspector});

  final bool initialDark;
  final int initialTab;
  final ValueNotifier<bool>? inspector;

  @override
  State<NeoDemoApp> createState() => _NeoDemoAppState();
}

class _NeoDemoAppState extends State<NeoDemoApp> {
  late bool _dark = widget.initialDark;
  late final ValueNotifier<bool> _inspector = widget.inspector ?? ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return TokenInspector(
      enabled: _inspector,
      child: MaterialApp(
        title: 'Neo Tokens Demo',
        debugShowCheckedModeBanner: false,
        theme: buildNeoTheme(NeoTokens.light, Brightness.light),
        darkTheme: buildNeoTheme(NeoTokens.dark, Brightness.dark),
        themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
        home: AppShell(
          initialTab: widget.initialTab,
          dark: _dark,
          onDarkChanged: (v) => setState(() => _dark = v),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.initialTab, required this.dark, required this.onDarkChanged});

  final int initialTab;
  final bool dark;
  final ValueChanged<bool> onDarkChanged;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  late int _tab = widget.initialTab;

  static const _items = [
    NavItem('Home', Icons.home_outlined),
    NavItem('Ask Neo', Icons.auto_awesome_outlined),
    NavItem('Settings', Icons.tune),
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final wide = MediaQuery.sizeOf(context).width >= t.navWidth * 3.5;
    final screen = switch (_tab) {
      0 => HomeScreen(onAsk: () => setState(() => _tab = 1)),
      1 => const AskNeoScreen(),
      _ => SettingsScreen(dark: widget.dark, onDarkChanged: widget.onDarkChanged),
    };
    final nav = NeoNav(
      items: _items,
      selected: _tab,
      onSelect: (i) => setState(() => _tab = i),
      vertical: wide,
    );
    final body = Stack(
      children: [
        Positioned.fill(
          child: SafeArea(
            child: wide
                ? Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: t.navWidth * 3),
                      child: screen,
                    ),
                  )
                : screen,
          ),
        ),
        Positioned(
          top: t.space2,
          right: t.space4,
          child: const SafeArea(child: InspectorToggle()),
        ),
      ],
    );
    return Scaffold(
      body: wide
          ? Row(
              children: [
                nav,
                Expanded(child: body),
              ],
            )
          : body,
      bottomNavigationBar: wide ? null : nav,
    );
  }
}
