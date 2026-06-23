import 'package:flutter/material.dart';
import '../app.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = PartScanApp.of(context)!;
    final l = app.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [Color(0xFF0D1B2A), Color(0xFF1B2838)]
                : [Color(0xFFF0F4F8), Color(0xFFE8EDF2)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(20),
            children: [
              // Header
              Row(
                children: [
                  Icon(Icons.settings_rounded, color: AppTheme.accentCyan),
                  SizedBox(width: 10),
                  Text(
                    l.get('settings'),
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
              SizedBox(height: 24),

              // Language section
              _SectionTitle(title: l.get('language'), icon: Icons.language_rounded),
              SizedBox(height: 12),
              _buildLanguageSelector(context, app, isDark),
              SizedBox(height: 24),

              // Appearance
              _SectionTitle(title: l.get('dark_mode'), icon: Icons.palette_rounded),
              SizedBox(height: 12),
              _buildThemeToggle(context, app, isDark),
              SizedBox(height: 24),

              // About
              _SectionTitle(title: l.get('about'), icon: Icons.info_rounded),
              SizedBox(height: 12),
              _buildAbout(l, isDark),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelector(BuildContext context, PartScanAppState app, bool isDark) {
    final l = app.l10n;
    final languages = [
      {'code': 'ar', 'name': l.get('arabic'), 'flag': '🇩🇿'},
      {'code': 'fr', 'name': l.get('french'), 'flag': '🇫🇷'},
      {'code': 'en', 'name': l.get('english'), 'flag': '🇬🇧'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardDark : AppTheme.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06),
        ),
      ),
      child: Column(
        children: languages.map((lang) {
          final isSelected = app.locale == lang['code'];
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => app.setLocale(lang['code']!),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.accentCyan.withOpacity(0.08) : null,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Text(lang['flag']!, style: TextStyle(fontSize: 24)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        lang['name']!,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                          color: isSelected ? AppTheme.accentCyan : null,
                        ),
                      ),
                    ),
                    if (isSelected)
                      Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppTheme.accentCyan,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.check_rounded, color: AppTheme.primaryDark, size: 16),
                      ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context, PartScanAppState app, bool isDark) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardDark : AppTheme.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
            color: AppTheme.accentCyan,
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              app.l10n.get('dark_mode'),
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Switch(
            value: isDark,
            onChanged: (_) => app.toggleTheme(),
            activeColor: AppTheme.accentCyan,
            activeTrackColor: AppTheme.accentCyan.withOpacity(0.3),
          ),
        ],
      ),
    );
  }

  Widget _buildAbout(dynamic l, bool isDark) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.cardDark : AppTheme.cardLight,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.black.withOpacity(0.06),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ShaderMask(
                shaderCallback: (bounds) => AppTheme.accentGradient.createShader(bounds),
                child: Text(
                  'PartScan',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.accentCyan.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l.get('version'),
                  style: TextStyle(fontSize: 12, color: AppTheme.accentCyan),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            l.get('about_desc'),
            style: TextStyle(
              color: AppTheme.textMuted,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _tag('🤖 Gemini AI'),
              _tag('🇩🇿 Made for Algeria'),
              _tag('🔧 Auto Parts'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppTheme.accentTeal.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.accentTeal.withOpacity(0.2)),
      ),
      child: Text(text, style: TextStyle(fontSize: 12, color: AppTheme.accentTeal)),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;
  const _SectionTitle({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppTheme.textMuted),
        SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textMuted,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
