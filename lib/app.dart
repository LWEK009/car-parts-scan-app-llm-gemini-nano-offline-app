import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/splash_screen.dart';
import 'l10n/app_localizations.dart';

class PartScanApp extends StatefulWidget {
  final String initialLocale;
  final bool initialDarkMode;

  const PartScanApp({
    super.key,
    required this.initialLocale,
    required this.initialDarkMode,
  });

  static PartScanAppState? of(BuildContext context) {
    return context.findAncestorStateOfType<PartScanAppState>();
  }

  @override
  State<PartScanApp> createState() => PartScanAppState();
}

class PartScanAppState extends State<PartScanApp> {
  late String _locale;
  late bool _isDark;

  String get locale => _locale;
  bool get isDark => _isDark;
  AppLocalizations get l10n => AppLocalizations(_locale);

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _isDark = widget.initialDarkMode;
  }

  Future<void> setLocale(String locale) async {
    setState(() => _locale = locale);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('locale', locale);
  }

  Future<void> toggleTheme() async {
    setState(() => _isDark = !_isDark);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', _isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PartScan',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(_locale),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ar'),
        Locale('fr'),
        Locale('en'),
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: _locale == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        );
      },
      home: const SplashScreen(),
    );
  }
}
