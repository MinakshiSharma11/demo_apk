import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';

/// One of the four square quick-action buttons on the Home screen.
class QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const QuickActionButton({super.key, required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: AppDimensions.quickActionIconSize,
            height: AppDimensions.quickActionIconSize,
            decoration: BoxDecoration(
              color: colors.surface0,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: colors.borderSubtle),
            ),
            child: Icon(icon, color: colors.brandPrimary, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: colors.fgSecondary),
          ),
        ],
      ),
    );
  }
}
