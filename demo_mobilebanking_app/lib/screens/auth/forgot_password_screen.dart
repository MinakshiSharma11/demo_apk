import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/validators.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/primary_button.dart';
import 'forgot_sent_screen.dart';

enum ForgotMode { username, password }

class ForgotPasswordScreen extends StatefulWidget {
  final ForgotMode mode;

  const ForgotPasswordScreen({super.key, required this.mode});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  String? _emailError;
  bool _isLoading = false;

  bool get _isPasswordMode => widget.mode == ForgotMode.password;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final email = _emailController.text;
    final isValid = Validators.isValidEmail(email);
    setState(() => _emailError = isValid ? null : 'Please enter a valid email address.');
    if (!isValid) return;

    setState(() => _isLoading = true);
    await Future.delayed(AppConstants.fakeNetworkDelay);
    if (!mounted) return;
    setState(() => _isLoading = false);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ForgotSentScreen(isPasswordMode: _isPasswordMode, email: email)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(title: Text(_isPasswordMode ? 'Forgot password' : 'Forgot username')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 24, 26, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                margin: const EdgeInsets.only(bottom: 18),
                decoration: BoxDecoration(color: colors.brandSubtle, borderRadius: BorderRadius.circular(16)),
                child: Icon(Icons.mail_outline, color: colors.brandPrimary, size: 26),
              ),
              Text(
                _isPasswordMode ? 'Reset your password' : 'Recover your username',
                style: AppTextStyles.h2.copyWith(color: colors.fgPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                _isPasswordMode
                    ? "Enter the email address linked to your account and we'll send you a password reset link."
                    : "Enter the email address linked to your account and we'll email you your username.",
                style: TextStyle(fontSize: 14, color: colors.fgTertiary, height: 1.5),
              ),
              const SizedBox(height: 24),
              AppTextField(
                label: 'Registered email address',
                controller: _emailController,
                icon: Icons.mail_outline,
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                errorText: _emailError,
              ),
              PrimaryButton(label: 'Send reset link', isLoading: _isLoading, onPressed: _handleSubmit),
            ],
          ),
        ),
      ),
    );
  }
}
