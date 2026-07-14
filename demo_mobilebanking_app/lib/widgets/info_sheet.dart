import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';
import '../core/theme/app_text_styles.dart';

/// A calm, on-brand bottom sheet for messages that deserve more room than a
/// two-second toast: features that aren't built yet, contact details,
/// policy stubs. Shows an icon, a short title, one line of context, and a
/// single "Got it" action - so tapping something unfinished still feels
/// like a considered part of the product instead of a dead end.
class InfoSheet {
  InfoSheet._();

  static Future<void> show(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String message,
    String buttonLabel = 'Got it',
    Color? iconColor,
    Color? iconBg,
  }) {
    final colors = context.colors;
    return showModalBottomSheet(
      context: context,
      backgroundColor: colors.surface0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: colors.borderDefault,
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                ),
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(color: iconBg ?? colors.brandSubtle, shape: BoxShape.circle),
                  child: Icon(icon, color: iconColor ?? colors.brandPrimary, size: 24),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  style: AppTextStyles.h3.copyWith(color: colors.fgPrimary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: TextStyle(fontSize: 13.5, color: colors.fgTertiary, height: 1.55),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  height: AppDimensions.inputHeight,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(sheetContext).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.brandPrimary,
                      foregroundColor: colors.fgInverse,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
                    ),
                    child: Text(buttonLabel),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
