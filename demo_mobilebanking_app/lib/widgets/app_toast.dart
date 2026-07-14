import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';

/// The kind of feedback a toast is communicating - drives which icon and
/// accent color it shows, using the same success/error/brand tokens as the
/// rest of the app rather than one flat, unstyled pill.
enum ToastType { success, error, info, neutral }

/// Shows a small pill-shaped toast near the bottom of the screen.
///
/// Use this for brief, transient feedback (a transfer succeeded, a login
/// failed, biometric scan status). For anything that needs more than one
/// line of explanation - a feature that isn't built yet, contact details,
/// policy stubs - use [InfoSheet] instead; a toast that vanishes in two
/// seconds is the wrong tool for "here's what to expect."
class AppToast {
  AppToast._();

  static void show(BuildContext context, String message, {ToastType type = ToastType.neutral}) {
    final colors = context.colors;

    final IconData icon;
    final Color iconColor;
    switch (type) {
      case ToastType.success:
        icon = Icons.check_circle;
        iconColor = colors.successFg;
        break;
      case ToastType.error:
        icon = Icons.error;
        iconColor = colors.errorFg;
        break;
      case ToastType.info:
        icon = Icons.info;
        iconColor = colors.brandHover;
        break;
      case ToastType.neutral:
        icon = Icons.check_circle_outline;
        iconColor = Colors.white70;
        break;
    }

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 17, color: iconColor),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                message,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5, color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF101828),
        behavior: SnackBarBehavior.floating,
        duration: AppConstants.toastDuration,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
        margin: const EdgeInsets.only(bottom: 90, left: 32, right: 32),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      ),
    );
  }
}
