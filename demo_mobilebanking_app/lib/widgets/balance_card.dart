import 'package:flutter/material.dart';
import '../core/state/change_notifier_provider.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/formatters.dart';
import '../models/account_model.dart';
import '../providers/bank_data_provider.dart';

/// The gradient hero card showing a *single* account's own balance and
/// number, with a working show/hide (eye) toggle.
///
/// One [BalanceCard] is rendered per account inside [BalanceCardCarousel] -
/// it never blends multiple accounts into one total, so what you see always
/// matches the account named on the card.
///
/// The toggle state lives in [BankDataProvider] and this widget listens to
/// it directly, so tapping the eye icon always rebuilds this card. The
/// balance and number are also wrapped in [AnimatedSwitcher] so a change
/// (e.g. right after a transfer) animates in instead of just silently
/// jumping to the new figure - that's what makes an updated balance
/// "clearly" register as changed rather than possibly going unnoticed.
class BalanceCard extends StatelessWidget {
  final AccountModel account;

  const BalanceCard({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    final bankData = ChangeNotifierProvider.of<BankDataProvider>(context);
    final colors = context.colors;
    final showBalance = bankData.showBalance;

    return Container(
      width: double.infinity,
      padding: AppDimensions.cardPaddingLarge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors.balanceGradient,
        ),
        boxShadow: [
          BoxShadow(color: colors.brandPrimary.withValues(alpha: 0.3), blurRadius: 24, offset: const Offset(0, 10)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // This card is placed inside a height-constrained SizedBox in
        // HomeScreen (the carousel's fixed height), and its two rows'
        // natural content height is shorter than that box - without
        // spaceBetween, both rows stack at the top and leave a dead gap of
        // gradient below the account-number row instead of the card's
        // content "covering" its full height edge to edge.
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.type.toUpperCase(),
                    style: AppTextStyles.caption.copyWith(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ClipRect(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      transitionBuilder: (child, animation) => FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(animation),
                          child: child,
                        ),
                      ),
                      child: Text(
                        showBalance ? Formatters.currency(account.balance) : '••••••',
                        key: ValueKey('${account.id}-${account.balance}-$showBalance'),
                        style: AppTextStyles.balanceAmount.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: bankData.toggleBalanceVisibility,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
                  child: Icon(
                    showBalance ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Account number', style: AppTextStyles.caption.copyWith(color: Colors.white.withValues(alpha: 0.75))),
                  const SizedBox(height: 4),
                  Text(
                    showBalance ? account.number : '•••• •••• ${account.id}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, letterSpacing: 0.6, color: Colors.white),
                  ),
                ],
              ),
              if (account.isPrimary)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text('PRIMARY', style: AppTextStyles.chip.copyWith(color: Colors.white)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}