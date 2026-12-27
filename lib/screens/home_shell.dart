import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../widgets/sanctuary_backdrop.dart';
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
  // 5 spacious bottom tabs (Home, Adhkar, Ruqyah, Tasbeeh, Qalbi).
  // Namaz Timings opens cleanly via Home card or top AppBar mosque icon.
  int _index = 0;
  int _adhkarTab = 0;
  int _ruqyahTab = 0;
  int _adhkarNavNonce = 0;
  int _ruqyahNavNonce = 0;
  int _refreshNonce = 0;

  void _navigateTo(int tab, {int subTab = 0}) {
    setState(() {
      _index = tab;
      if (tab == 1) {
        _adhkarTab = subTab;
        _adhkarNavNonce++;
      }
      if (tab == 2) {
        _ruqyahTab = subTab;
        _ruqyahNavNonce++;
      }
    });
  }

  Future<void> _openPrayerTimes() async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Directionality(
          textDirection: AppStrings.isRtl(widget.lang)
              ? TextDirection.rtl
              : TextDirection.ltr,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                AppStrings.pick(
                  widget.lang,
                  en: 'Regional Namaz Timings',
                  ur: 'علاقائی اوقاتِ نماز',
                  ar: 'مواقيت الصلاة',
                ),
              ),
            ),
            body: SanctuaryBackdrop(
              child: SafeArea(
                top: false,
                child: PrayerScreen(lang: widget.lang),
              ),
            ),
          ),
        ),
      ),
    );
    if (mounted) setState(() => _refreshNonce++);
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
        refreshNonce: _refreshNonce,
        onOpenPrayer: _openPrayerTimes,
        onNavigate: _navigateTo,
      ),
      AdhkarScreen(
        lang: l,
        requestedTab: _adhkarTab,
        navNonce: _adhkarNavNonce,
        onProgressChanged: () => setState(() => _refreshNonce++),
      ),
      RuqyahScreen(
        lang: l,
        requestedTab: _ruqyahTab,
        navNonce: _ruqyahNavNonce,
      ),
      TasbeehScreen(
        lang: l,
        onCountChanged: () => setState(() => _refreshNonce++),
      ),
      QalbiScreen(lang: l),
    ];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Text(
          AppStrings.appName(l),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppTheme.accent(context),
          ),
        ),
        actions: [
          IconButton(
            onPressed: _openPrayerTimes,
            tooltip: AppStrings.navNamaz(l),
            icon: Icon(
              Icons.mosque_outlined,
              color: AppTheme.accent(context),
              size: 20,
            ),
          ),
          TextButton(
            onPressed: _cycleLang,
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.accent(context),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: const Size(40, 36),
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
      body: SanctuaryBackdrop(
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
