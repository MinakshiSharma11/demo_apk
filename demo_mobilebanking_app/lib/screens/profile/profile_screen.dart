import 'package:flutter/material.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_navigation.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_card.dart';
import '../../widgets/confirm_dialog.dart';
import '../../widgets/info_sheet.dart';
import '../accounts/casa_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = ChangeNotifierProvider.of<AuthProvider>(context);
    final themeProvider = ChangeNotifierProvider.of<ThemeProvider>(context);
    final colors = context.colors;
    final user = auth.currentUser;

    return SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding,
          AppSpacing.screenPadding,
          AppSpacing.screenPadding,
          AppSpacing.bottomSafeGap,
        ),
        children: [
          AppCard(
            padding: AppDimensions.cardPaddingLarge,
            child: Column(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: colors.brandPrimary,
                      backgroundImage: auth.avatarBytes != null
                          ? MemoryImage(auth.avatarBytes!)
                          : null,
                      child: auth.avatarBytes == null
                          ? Text(
                              auth.initials,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 24),
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: -2,
                      right: -2,
                      child: _AvatarEditButton(onTap: () => _pickAvatar(context, auth)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(auth.displayName, style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
                const SizedBox(height: 2),
                Text(user?.email ?? 'guest@example.com', style: AppTextStyles.caption.copyWith(color: colors.fgTertiary)),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Text('Preferences', style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: Icon(
                themeProvider.isDarkMode ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                color: colors.fgTertiary,
              ),
              title: Text('Dark mode', style: TextStyle(fontSize: 15, color: colors.fgPrimary)),
              subtitle: Text(themeProvider.isDarkMode ? 'On' : 'Off', style: TextStyle(fontSize: 12, color: colors.fgTertiary)),
              value: themeProvider.isDarkMode,
              activeColor: colors.brandPrimary,
              onChanged: (_) => themeProvider.toggleTheme(),
            ),
          ),
          const SizedBox(height: 26),
          Text('Account', style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
          const SizedBox(height: 12),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ProfileTile(
                  icon: Icons.person_outline,
                  label: 'Personal details',
                  onTap: () => InfoSheet.show(
                    context,
                    icon: Icons.person_outline,
                    title: 'Personal details',
                    message: 'Editing your personal details from the app is coming in a future release. '
                        "For now, please visit your nearest branch or contact support to update this information.",
                  ),
                ),
                Divider(height: 1, color: colors.borderSubtle, indent: 16, endIndent: 16),
                _ProfileTile(
                  icon: Icons.account_balance_outlined,
                  label: 'CASA accounts',
                  onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CasaListScreen())),
                ),
                Divider(height: 1, color: colors.borderSubtle, indent: 16, endIndent: 16),
                _ProfileTile(
                  icon: Icons.lock_outline,
                  label: 'Security & login',
                  onTap: () => InfoSheet.show(
                    context,
                    icon: Icons.lock_outline,
                    title: 'Security & login',
                    message: "Two-factor authentication, device management and login history are on their way. "
                        "We'll let you know the moment they're ready.",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _confirmLogout(context),
              icon: Icon(Icons.logout, color: colors.errorFg),
              label: Text('Log out', style: TextStyle(color: colors.errorFg, fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                backgroundColor: colors.errorBg,
                side: BorderSide(color: colors.errorBorder),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickAvatar(BuildContext context, AuthProvider auth) async {
    final error = await auth.pickAvatar();
    if (error != null && context.mounted) {
      InfoSheet.show(
        context,
        icon: Icons.photo_outlined,
        title: "Couldn't set photo",
        message: error,
      );
    }
  }

  void _confirmLogout(BuildContext context) {
    final colors = context.colors;
    showDialog(
      context: context,
      builder: (_) => ConfirmDialog(
        icon: Icons.logout,
        iconBg: colors.errorBg,
        iconColor: colors.errorFg,
        title: 'Log out of Northbridge?',
        message: "You'll need to log in again to access your accounts.",
        confirmLabel: 'Log out',
        confirmColor: colors.errorFg,
        onConfirm: () => AppNavigation.logout(context),
      ),
    );
  }
}

/// Small edit badge pinned to the bottom-right of the avatar. Tapping it
/// opens the device photo gallery directly (no action sheet) per the
/// gallery-only-for-now decision.
class _AvatarEditButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AvatarEditButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ClipOval(
      child: Material(
        color: colors.brandPrimary,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: colors.surface0, width: 2),
            ),
            child: const Icon(Icons.image_outlined, size: 14, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProfileTile({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListTile(
      leading: Icon(icon, color: colors.fgTertiary),
      title: Text(label, style: TextStyle(fontSize: 15, color: colors.fgPrimary, fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.chevron_right, color: colors.fgTertiary, size: 18),
      onTap: onTap,
    );
  }
}