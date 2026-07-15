import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/validators.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_toast.dart';
import '../../widgets/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();

  String? _mobileError;
  String? _emailError;

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _emailController.dispose();
    _usernameController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final mobileValid = Validators.isValidIndianMobile(_mobileController.text);
    final emailValid = Validators.isValidEmail(_emailController.text);

    setState(() {
      _mobileError = mobileValid ? null : 'Enter a valid 10-digit mobile number.';
      _emailError = emailValid ? null : 'Please enter a valid email address.';
    });

    if (!mobileValid || !emailValid) return;

    AppToast.show(
      context,
      "Registration request submitted — we'll be in touch shortly",
      type: ToastType.success,
    );
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      Navigator.of(context).pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Register with your details linked to your bank relationship to get started.',
                style: TextStyle(fontSize: 14, color: colors.fgTertiary),
              ),
              const SizedBox(height: 20),
              AppTextField(label: 'Full name', controller: _nameController, icon: Icons.person_outline, hint: 'As per bank records'),
              AppTextField(
                label: 'Registered mobile number',
                controller: _mobileController,
                icon: Icons.phone_outlined,
                hint: '+91 00000 00000',
                keyboardType: TextInputType.phone,
                errorText: _mobileError,
              ),
              AppTextField(
                label: 'Email address',
                controller: _emailController,
                icon: Icons.mail_outline,
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                errorText: _emailError,
              ),
              AppTextField(label: 'Create username', controller: _usernameController, icon: Icons.badge_outlined, hint: 'Choose a username'),
              const SizedBox(height: 4),
              PrimaryButton(label: 'Submit request', onPressed: _handleSubmit),
            ],
          ),
        ),
      ),
    );
  }
}