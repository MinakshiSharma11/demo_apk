import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_navigation.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/app_toast.dart';
import '../../widgets/primary_button.dart';
import 'forgot_password_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // Local widget state - toggling this always rebuilds this screen, which is
  // what makes the show/hide password icon work reliably.
  bool _obscurePassword = true;
  bool _isLoading = false;
  String? _usernameError;
  String? _passwordError;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _togglePasswordVisibility() => setState(() => _obscurePassword = !_obscurePassword);

  Future<void> _handleLogin() async {
    final username = _usernameController.text;
    final password = _passwordController.text;

    setState(() {
      _usernameError = Validators.isNotEmpty(username) ? null : 'Please enter your username.';
      _passwordError = Validators.isNotEmpty(password) ? null : 'Please enter your password.';
    });
    if (_usernameError != null || _passwordError != null) return;

    setState(() => _isLoading = true);
    await Future.delayed(AppConstants.fakeNetworkDelay);
    if (!mounted) return;

    final auth = ChangeNotifierProvider.of<AuthProvider>(context, listen: false);
    final error = auth.login(username, password);

    setState(() => _isLoading = false);
    if (error != null) {
      AppToast.show(context, error, type: ToastType.error);
      return;
    }
    AppNavigation.onLoginSuccess(context);
  }

  void _handleBiometric(String kind) {
  AppToast.show(
    context,
    '$kind authentication will be available in a future update.',
    type: ToastType.info,
  );
}

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(color: colors.brandPrimary, borderRadius: BorderRadius.circular(16)),
                  child: const Icon(Icons.account_balance, color: Colors.white, size: 28),
                ),
                Text('Welcome back', style: AppTextStyles.h1.copyWith(color: colors.fgPrimary)),
                const SizedBox(height: 6),
                Text('Log in to manage your accounts', style: TextStyle(fontSize: 14, color: colors.fgTertiary)),
                const SizedBox(height: 28),
                AppTextField(
                  label: 'Username',
                  controller: _usernameController,
                  icon: Icons.person_outline,
                  hint: 'Enter username',
                  errorText: _usernameError,
                ),
                AppTextField(
                  label: 'Password',
                  controller: _passwordController,
                  icon: Icons.lock_outline,
                  hint: 'Enter password',
                  obscureText: _obscurePassword,
                  errorText: _passwordError,
                  suffix: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _togglePasswordVisibility,
                    child: Icon(
                      _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                      size: 18,
                      color: colors.fgTertiary,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ForgotPasswordScreen(mode: ForgotMode.username)),
                      ),
                      child: const Text('Forgot username?'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ForgotPasswordScreen(mode: ForgotMode.password)),
                      ),
                      child: const Text('Forgot password?'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                PrimaryButton(label: 'Log in', isLoading: _isLoading, onPressed: _handleLogin),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(child: Divider(color: colors.borderSubtle)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text('or use biometrics', style: TextStyle(fontSize: 12, color: colors.fgTertiary)),
                    ),
                    Expanded(child: Divider(color: colors.borderSubtle)),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _BiometricButton(icon: Icons.face_outlined, onTap: () => _handleBiometric('Face ID')),
                    const SizedBox(width: 14),
                    _BiometricButton(icon: Icons.fingerprint, onTap: () => _handleBiometric('Fingerprint')),
                  ],
                ),
                const SizedBox(height: 26),
                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      Text('New to Demo Bank? ', style: TextStyle(fontSize: 13.5, color: colors.fgTertiary)),
                      GestureDetector(
                        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegisterScreen())),
                        child: Text(
                          'Create account',
                          style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: colors.brandPrimary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    'Demo credentials — rahul.mehta / Passw0rd! or demo / demo123',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11.5, color: colors.fgTertiary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BiometricButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _BiometricButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: colors.surface1,
          border: Border.all(color: colors.borderDefault, width: 1.5),
        ),
        child: Icon(icon, color: colors.brandPrimary, size: 24),
      ),
    );
  }
}
