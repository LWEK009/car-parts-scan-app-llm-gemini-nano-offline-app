import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final locale = prefs.getString('locale') ?? 'fr';
  final isDark = prefs.getBool('isDark') ?? true;
  runApp(PartScanApp(initialLocale: locale, initialDarkMode: isDark));
}
