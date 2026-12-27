import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/app_storage.dart';
import 'core/app_strings.dart';
import 'core/app_theme.dart';
import 'screens/home_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.init();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const SakinahApp());
}

class SakinahApp extends StatefulWidget {
  const SakinahApp({super.key});

  @override
  State<SakinahApp> createState() => _SakinahAppState();
}

class _SakinahAppState extends State<SakinahApp> {
  bool _isDark = AppStorage.isDarkMode;
  AppLang _lang = AppStorage.language;

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
    AppStorage.setDarkMode(_isDark);
  }

  void _setLang(AppLang lang) {
    setState(() => _lang = lang);
    AppStorage.setLanguage(lang);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Sakinah Tuma'ninah",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(_lang.name),
      supportedLocales: const [Locale('en'), Locale('ur'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Directionality(
        textDirection:
            AppStrings.isRtl(_lang) ? TextDirection.rtl : TextDirection.ltr,
        child: HomeShell(
          lang: _lang,
          isDark: _isDark,
          onToggleTheme: _toggleTheme,
          onChangeLang: _setLang,
        ),
      ),
    );
  }
}
