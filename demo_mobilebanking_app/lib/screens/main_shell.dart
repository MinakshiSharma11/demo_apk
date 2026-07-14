import 'package:flutter/material.dart';
import '../core/utils/app_navigation.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_toast.dart';
import 'about/about_screen.dart';
import 'accounts/casa_list_screen.dart';
import 'home/home_screen.dart';
import 'payments/payments_screen.dart';
import 'profile/profile_screen.dart';

/// Hosts the 4 bottom-navigation tabs (Home, Profile, Payments, About).
///
/// This is what fixes the "bottom nav moves while scrolling" bug from the
/// prototype: each tab is just scrollable *content* with no `Scaffold` of
/// its own. The single [Scaffold] here supplies `bottomNavigationBar`,
/// which Flutter always docks outside the scrollable `body` - so the nav
/// bar can never be pushed around by a tab's internal scrolling, no matter
/// how the content scrolls.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _titles = ['Home', 'Profile', 'Transfer', 'About'];

  void _goToTab(int index) => setState(() => _currentIndex = index);

  void _openCasaAccounts() {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => const CasaListScreen()));
  }

  void _logout() => AppNavigation.logout(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        leading: _currentIndex == 0
            ? Builder(
                builder: (context) => IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : IconButton(
                icon: const Icon(Icons.arrow_back),
                tooltip: 'Back to Home',
                onPressed: () => _goToTab(0),
              ),
        actions: _currentIndex == 0
            ? [
                IconButton(
                  icon: const Icon(Icons.notifications_none),
                  onPressed: () => AppToast.show(
                    context,
                    "You're all caught up — no new notifications",
                    type: ToastType.info,
                  ),
                ),
              ]
            : null,
      ),
      drawer: AppDrawer(
        onNavigateTab: _goToTab,
        onOpenAccounts: _openCasaAccounts,
        onLogout: _logout,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(onOpenAccounts: _openCasaAccounts, onOpenPayments: () => _goToTab(2)),
          const ProfileScreen(),
          const PaymentsScreen(),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _goToTab,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.compare_arrows), label: 'Payments'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), activeIcon: Icon(Icons.info), label: 'About'),
        ],
      ),
    );
  }
}