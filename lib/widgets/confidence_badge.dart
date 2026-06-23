import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ConfidenceBadge extends StatelessWidget {
  final String level;
  final String label;
  const ConfidenceBadge({super.key, required this.level, required this.label});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;
    switch (level.toLowerCase()) {
      case 'high':
        color = AppTheme.successGreen;
        icon = Icons.verified_rounded;
        break;
      case 'medium':
        color = AppTheme.warningYellow;
        icon = Icons.info_rounded;
        break;
      default:
        color = AppTheme.errorRed;
        icon = Icons.warning_rounded;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.4), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
