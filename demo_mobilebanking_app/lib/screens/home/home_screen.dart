import 'package:demo_mobilebanking_app/widgets/edit_quick_actions_sheet.dart';
import 'package:flutter/material.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../data/dummy_data.dart';
import '../../models/loan_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bank_data_provider.dart';
import '../../widgets/balance_card.dart';
import '../../widgets/info_sheet.dart';
import '../../widgets/loan_progress_card.dart';
import '../../widgets/quick_action_button.dart';
import '../../widgets/section_header.dart';
import '../../providers/dashboard_provider.dart';
import '../../models/quick_action_model.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenAccounts;
  final VoidCallback onOpenPayments;

  const HomeScreen({
    super.key,
    required this.onOpenAccounts,
    required this.onOpenPayments,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(viewportFraction: 0.92);

  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ChangeNotifierProvider.of<AuthProvider>(
      context,
      listen: false,
    );
    // listen: true (the default) - this is what makes the balance card
    // update the instant a transfer completes, even though HomeScreen is
    // kept alive off-screen inside MainShell's IndexedStack.
    final bankData = ChangeNotifierProvider.of<BankDataProvider>(context);
    final dashboard = ChangeNotifierProvider.of<DashboardProvider>(context);
    final user = auth.currentUser!;
    final accounts = bankData.accountsForUser(user);
    // final primaryAccount = accounts.firstWhere(
    //   (a) => a.isPrimary,
    //   orElse: () => accounts.first,
    // );
    // final totalBalance = bankData.totalBalanceForUser(user);
    final colors = context.colors;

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
          Text.rich(
            TextSpan(
              text: 'Good day, ',
              style: TextStyle(fontSize: 14, color: colors.fgTertiary),
              children: [
                TextSpan(
                  text: auth.displayName,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: colors.fgPrimary,
                  ),
                ),
                const TextSpan(text: ' \u{1F44B}'),
              ],
            ),
          ),
          // Was a raw `14` - now on the same AppSpacing scale as the rest
          // of the screen instead of a one-off magic number.
          const SizedBox(height: AppSpacing.lg),

          Column(
            children: [
              SizedBox(
                height: 190, // Adjust if your BalanceCard is taller/shorter
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: accounts.length,
                  // padEnds defaults to true, which reserves extra leading/
                  // trailing space (half of the 8% left over by
                  // viewportFraction: 0.92) so the first/last page can still
                  // center on scroll. That extra leading space is what was
                  // pushing the first card to the right of the screen's
                  // other left-aligned content (greeting text, quick
                  // actions, loan cards) - this is the fix for the "side
                  // margin" / alignment feedback.
                  padEnds: false,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemBuilder: (context, index) {
                    final isLast = index == accounts.length - 1;
                    return Padding(
                      // Only pad between cards, not after the last one, so
                      // the final card also sits flush with the screen edge
                      // instead of leaving a stray 8px gap on that side.
                      padding: EdgeInsets.only(right: isLast ? 0 : 8),
                      child: BalanceCard(account: accounts[index]),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(accounts.length, (index) {
                  final isSelected = index == _currentPage;

                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: isSelected ? 22 : 8,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colors.brandPrimary
                          : colors.borderDefault,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  );
                }),
              ),
            ],
          ),

          // Was a bespoke Row with its own SizedBox(22) above it - now
          // routed through SectionHeader (same widget "Loans & finance
          // overview" already uses below) so "Quick actions" gets the exact
          // same 12/12 vertical rhythm instead of a different, inconsistent
          // gap. Your Edit button/bottom sheet behavior is unchanged, just
          // passed in as SectionHeader's trailing widget.
          SectionHeader(
            title: 'Quick actions',
            trailing: TextButton.icon(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) => const EditQuickActionsSheet(),
                );
              },
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit'),
            ),
          ),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.78,
            children: dashboard.quickActions.map<Widget>((action) {
              switch (action.type) {
                case QuickActionType.transfer:
                  return QuickActionButton(
                    icon: action.icon,
                    label: action.label,
                    onTap: widget.onOpenPayments,
                  );

                case QuickActionType.accounts:
                  return QuickActionButton(
                    icon: action.icon,
                    label: action.label,
                    onTap: widget.onOpenAccounts,
                  );

                case QuickActionType.statement:
                  return QuickActionButton(
                    icon: action.icon,
                    label: action.label,
                    onTap: () => _showStatementInfo(context),
                  );

                case QuickActionType.support:
                  return QuickActionButton(
                    icon: action.icon,
                    label: action.label,
                    onTap: () => _showSupportInfo(context),
                  );
              }
            }).toList(),
          ),
          const SectionHeader(title: 'Loans & finance overview'),
          for (final loan in DummyData.loans)
            LoanProgressCard(
              loan: loan,
              onTap: () => _showLoanInfo(context, loan),
            ),
        ],
      ),
    );
  }

  void _showStatementInfo(BuildContext context) {
    InfoSheet.show(
      context,
      icon: Icons.description_outlined,
      title: 'Account statements',
      message:
          "Downloadable PDF statements are coming in an upcoming release. "
          "In the meantime, you can review your recent transactions from any account's detail page.",
    );
  }

  void _showSupportInfo(BuildContext context) {
    final colors = _colorsOf(context);
    InfoSheet.show(
      context,
      icon: Icons.headset_mic_outlined,
      iconBg: colors.successBg,
      iconColor: colors.successFg,
      title: "We're here to help",
      message:
          'Reach our support team anytime at 1800-000-0000. '
          'Our lines are open 24/7 for account and transaction queries.',
    );
  }

  void _showLoanInfo(BuildContext context, LoanModel loan) {
    InfoSheet.show(
      context,
      icon: loan.icon == LoanIcon.home
          ? Icons.house_outlined
          : Icons.credit_card_outlined,
      title: loan.title,
      message:
          'Detailed statements, repayment schedules and prepayment options for this loan '
          'are coming in a later phase. Your current outstanding balance is shown above.',
    );
  }

  AppColors _colorsOf(BuildContext context) => context.colors;
}