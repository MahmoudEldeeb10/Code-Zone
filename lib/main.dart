import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'theme_preview_screen.dart';

void main() {
  runApp(const PreviewApp());
}

/// TEMPORARY app, only to test the theme. It will be replaced in Phase 2C.
class PreviewApp extends StatefulWidget {
  const PreviewApp({super.key});

  @override
  State<PreviewApp> createState() => _PreviewAppState();
}

class _PreviewAppState extends State<PreviewApp> {
  bool _isDark = false;
  bool _isArabic = true;

  @override
  Widget build(BuildContext context) {
    final String languageCode = _isArabic ? 'ar' : 'en';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Code Zone',
      theme: AppTheme.light(languageCode),
      darkTheme: AppTheme.dark(languageCode),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      // Temporary way to flip the layout direction (real localization: 2B).
      builder: (context, child) {
        return Directionality(
          textDirection: _isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        );
      },
      home: ThemePreviewScreen(
        isDark: _isDark,
        isArabic: _isArabic,
        onDarkChanged: (value) => setState(() => _isDark = value),
        onArabicChanged: (value) => setState(() => _isArabic = value),
      ),
    );
  }
}
