import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'dart:ui';
import '../app.dart';
import '../models/scan_result.dart';
import '../services/database_service.dart';
import '../theme/app_theme.dart';
import '../widgets/scan_card.dart';
import 'result_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final DatabaseService _db = DatabaseService();
  List<ScanResult> _scans = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadScans();
  }

  Future<void> _loadScans() async {
    final scans = await _db.getAllScans();
    if (mounted) {
      setState(() {
        _scans = scans;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = PartScanApp.of(context)!.l10n;
    
    return Scaffold(
      backgroundColor: AppTheme.primaryDark,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primaryDark,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
              title: Text(
                l.get('history'),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textLight,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Positioned(
                    top: -50,
                    right: -50,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppTheme.accentPurple.withOpacity(0.15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              if (_scans.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppTheme.errorRed),
                  onPressed: () async {
                    await _db.clearAll();
                    setState(() => _scans.clear());
                  },
                ),
              const SizedBox(width: 16),
            ],
          ),
          if (_isLoading)
            const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator(color: AppTheme.accentCyan)),
            )
          else if (_scans.isEmpty)
            SliverFillRemaining(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.history_rounded, size: 80, color: AppTheme.textMuted.withOpacity(0.5)),
                    const SizedBox(height: 16),
                    Text(l.get('no_history'), style: const TextStyle(color: AppTheme.textLight, fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final scan = _scans[index];
                    return AnimationConfiguration.staggeredList(
                      position: index,
                      duration: const Duration(milliseconds: 500),
                      child: SlideAnimation(
                        verticalOffset: 60.0,
                        curve: Curves.easeOutQuart,
                        child: FadeInAnimation(
                          child: ScanCard(
                            scan: scan,
                            locale: PartScanApp.of(context)!.locale,
                            onTap: () {
                              final file = File(scan.imagePath);
                              if (file.existsSync()) {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => ResultScreen(imageFile: file)));
                              }
                            },
                          ),
                        ),
                      ),
                    );
                  },
                  childCount: _scans.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
