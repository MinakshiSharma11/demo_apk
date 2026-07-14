import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/formatters.dart';
import '../models/account_model.dart';
import 'app_card.dart';

/// A single row on the CASA accounts list screen.
class AccountListCard extends StatelessWidget {
  final AccountModel account;
  final VoidCallback onTap;

  const AccountListCard({super.key, required this.account, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: colors.brand25, borderRadius: BorderRadius.circular(AppRadius.sm)),
            child: Icon(Icons.account_balance_outlined, color: colors.brandPrimary, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(account.type, style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
                const SizedBox(height: 2),
                Text(account.maskedNumber, style: AppTextStyles.caption.copyWith(color: colors.fgTertiary)),
              ],
            ),
          ),
          Text(
            Formatters.currency(account.balance),
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5, color: colors.fgPrimary),
          ),
          const SizedBox(width: 6),
          Icon(Icons.chevron_right, color: colors.fgTertiary, size: 18),
        ],
      ),
    );
  }
}
