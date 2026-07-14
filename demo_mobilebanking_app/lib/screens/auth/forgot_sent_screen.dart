import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/primary_button.dart';

class ForgotSentScreen extends StatelessWidget {
  final bool isPasswordMode;
  final String email;

  const ForgotSentScreen({super.key, required this.isPasswordMode, required this.email});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final message = isPasswordMode
        ? "We've sent a password reset link to $email. Follow the instructions to set a new password."
        : "We've sent your registered username to $email.";

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(color: colors.successBg, shape: BoxShape.circle),
                  child: Icon(Icons.check, color: colors.successFg, size: 32),
                ),
                const SizedBox(height: 18),
                Text('Check your inbox', style: AppTextStyles.h2.copyWith(color: colors.fgPrimary)),
                const SizedBox(height: 10),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: colors.fgTertiary, height: 1.6),
                ),
                const SizedBox(height: 28),
                PrimaryButton(
                  label: 'Back to login',
                  onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
