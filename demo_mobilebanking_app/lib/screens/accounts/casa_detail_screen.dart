import 'package:flutter/material.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../providers/bank_data_provider.dart';
import '../../widgets/app_card.dart';
import '../../widgets/info_sheet.dart';
import '../../widgets/secondary_button.dart';
import '../../widgets/transaction_tile.dart';

class CasaDetailScreen extends StatelessWidget {
  /// Looked up live from [BankDataProvider] on every build (rather than
  /// taking an AccountModel snapshot) so this screen reflects the current
  /// balance even if you navigated here before making a transfer.
  final String accountId;

  const CasaDetailScreen({super.key, required this.accountId});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bankData = ChangeNotifierProvider.of<BankDataProvider>(context); // listen: true
    final account = bankData.accountById(accountId);
    final transactions = bankData.transactionsForAccount(accountId);

    return Scaffold(
      appBar: AppBar(title: Text(account.type)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Container(
            width: double.infinity,
            padding: AppDimensions.cardPaddingLarge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors.balanceGradient),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AVAILABLE BALANCE',
                  style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.75), fontWeight: FontWeight.w700, letterSpacing: 0.6),
                ),
                const SizedBox(height: 6),
                Text(Formatters.currency(account.balance), style: AppTextStyles.balanceAmount.copyWith(color: Colors.white)),
                const SizedBox(height: 14),
                Text('Account ${account.maskedNumber}', style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _StatRow(label: 'Account type', value: account.type),
                _StatRow(label: 'Account number', value: account.number),
                _StatRow(label: 'IFSC code', value: account.ifsc),
                _StatRow(label: 'Branch', value: account.branch, showDivider: false),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SecondaryButton(
            label: 'View account statement',
            icon: Icons.description_outlined,
            onPressed: () => InfoSheet.show(
              context,
              icon: Icons.description_outlined,
              title: 'Account statements',
              message: "Downloadable PDF statements for ${account.maskedNumber} are coming in an upcoming release. "
                  "In the meantime, your recent transactions are listed below.",
            ),
          ),
          const SizedBox(height: 26),
          Text('Recent transactions', style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
          const SizedBox(height: 12),
          AppCard(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                for (int i = 0; i < transactions.length; i++)
                  TransactionTile(transaction: transactions[i], showDivider: i != transactions.length - 1),
                if (transactions.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text('No recent transactions', style: TextStyle(color: colors.fgTertiary, fontSize: 13)),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;

  const _StatRow({required this.label, required this.value, this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: TextStyle(fontSize: 13.5, color: colors.fgTertiary)),
              Text(value, style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: colors.fgPrimary)),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: colors.borderSubtle),
      ],
    );
  }
}
