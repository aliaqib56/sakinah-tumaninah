import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import 'adhkar_screen.dart';
import 'home_screen.dart';
import 'prayer_screen.dart';
import 'qalbi_screen.dart';
import 'ruqyah_screen.dart';
import 'tasbeeh_screen.dart';

class HomeShell extends StatefulWidget {
  final AppLang lang;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final ValueChanged<AppLang> onChangeLang;

  const HomeShell({
    super.key,
    required this.lang,
    required this.isDark,
    required this.onToggleTheme,
    required this.onChangeLang,
  });

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  int _adhkarInitialTab = 0;
  int _ruqyahInitialTab = 0;

  void _navigateTo(int tab, {int subTab = 0}) {
    setState(() {
      _index = tab;
      if (tab == 2) _adhkarInitialTab = subTab;
      if (tab == 3) _ruqyahInitialTab = subTab;
    });
  }

  void _cycleLang() {
    final values = AppLang.values;
    final next = values[(values.indexOf(widget.lang) + 1) % values.length];
    widget.onChangeLang(next);
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lang;
    final screens = [
      HomeScreen(
        lang: l,
        onNavigate: _navigateTo,
      ),
      PrayerScreen(lang: l),
      AdhkarScreen(
        key: ValueKey('adhkar_$_adhkarInitialTab'),
        lang: l,
        initialTab: _adhkarInitialTab,
      ),
      RuqyahScreen(
        key: ValueKey('ruqyah_$_ruqyahInitialTab'),
        lang: l,
        initialTab: _ruqyahInitialTab,
      ),
      TasbeehScreen(lang: l),
      QalbiScreen(lang: l),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Text(
          AppStrings.appName(l),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppTheme.accent(context),
          ),
        ),
        actions: [
          TextButton(
            onPressed: _cycleLang,
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.accent(context),
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
            child: Text(
              AppStrings.code(l),
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          IconButton(
            onPressed: widget.onToggleTheme,
            tooltip: 'Switch theme',
            icon: Icon(
              widget.isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round,
              color: AppTheme.accent(context),
              size: 20,
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: widget.isDark
              ? const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppTheme.darkBgDeep,
                    AppTheme.darkBgMid,
                    AppTheme.darkBgDeep,
                  ],
                )
              : null,
        ),
        child: SafeArea(
          top: false,
          child: IndexedStack(index: _index, children: screens),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: AppStrings.navHome(l),
          ),
          NavigationDestination(
            icon: const Icon(Icons.schedule_outlined),
            selectedIcon: const Icon(Icons.schedule_rounded),
            label: AppStrings.navNamaz(l),
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book_rounded),
            label: AppStrings.navAdhkar(l),
          ),
          NavigationDestination(
            icon: const Icon(Icons.shield_outlined),
            selectedIcon: const Icon(Icons.shield_rounded),
            label: AppStrings.navRuqyah(l),
          ),
          NavigationDestination(
            icon: const Icon(Icons.radio_button_checked_outlined),
            selectedIcon: const Icon(Icons.radio_button_checked),
            label: AppStrings.navTasbeeh(l),
          ),
          NavigationDestination(
            icon: const Icon(Icons.favorite_border_rounded),
            selectedIcon: const Icon(Icons.favorite_rounded),
            label: AppStrings.navQalbi(l),
          ),
        ],
      ),
    );
  }
}
