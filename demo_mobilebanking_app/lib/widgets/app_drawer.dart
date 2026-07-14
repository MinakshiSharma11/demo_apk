import 'package:flutter/material.dart';
import '../core/state/change_notifier_provider.dart';
import '../core/theme/app_colors.dart';
import '../providers/auth_provider.dart';
import 'confirm_dialog.dart';

/// The slide-out navigation drawer, mirroring the prototype's hamburger
/// menu: profile summary header, quick links, and logout.
class AppDrawer extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;
  final VoidCallback onOpenAccounts;
  final VoidCallback onLogout;

  const AppDrawer({
    super.key,
    required this.onNavigateTab,
    required this.onOpenAccounts,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final auth = ChangeNotifierProvider.of<AuthProvider>(context);
    final colors = context.colors;
    final name = auth.displayName;
    final email = auth.currentUser?.email ?? 'guest@example.com';

    return Drawer(
      backgroundColor: colors.surface0,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [colors.brandPrimary, colors.brandPressed],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child: Text(auth.initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 20)),
                  ),
                  const SizedBox(height: 10),
                  Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                  Text(email, style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12.5)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(10),
                children: [
                  _DrawerItem(
                    icon: Icons.account_balance_outlined,
                    label: 'CASA Accounts',
                    onTap: () {
                      Navigator.pop(context);
                      onOpenAccounts();
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.compare_arrows,
                    label: 'Payments',
                    onTap: () {
                      Navigator.pop(context);
                      onNavigateTab(2);
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.info_outline,
                    label: 'About',
                    onTap: () {
                      Navigator.pop(context);
                      onNavigateTab(3);
                    },
                  ),
                  Divider(color: colors.borderSubtle, height: 24),
                  _DrawerItem(
                    icon: Icons.logout,
                    label: 'Log out',
                    color: colors.errorFg,
                    onTap: () {
                      Navigator.pop(context);
                      _confirmLogout(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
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
        onConfirm: onLogout,
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _DrawerItem({required this.icon, required this.label, required this.onTap, this.color});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ListTile(
      leading: Icon(icon, color: color ?? colors.fgTertiary),
      title: Text(label, style: TextStyle(color: color ?? colors.fgPrimary, fontWeight: FontWeight.w500, fontSize: 15)),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}
