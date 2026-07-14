import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/formatters.dart';
import '../models/transaction_model.dart';

/// A single credit/debit row shown in an account's recent-transactions list.
class TransactionTile extends StatelessWidget {
  final TransactionModel transaction;
  final bool showDivider;

  const TransactionTile({super.key, required this.transaction, this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isCredit = transaction.isCredit;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 13),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: isCredit ? colors.successBg : colors.errorBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCredit ? Icons.arrow_upward : Icons.arrow_downward,
                  size: 16,
                  color: isCredit ? colors.successFg : colors.errorFg,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(transaction.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: colors.fgPrimary)),
                    const SizedBox(height: 2),
                    Text(transaction.date, style: TextStyle(fontSize: 12, color: colors.fgTertiary)),
                  ],
                ),
              ),
              Text(
                '${isCredit ? '+' : '-'} ${Formatters.currency(transaction.amount)}',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: isCredit ? colors.successFg : colors.fgPrimary),
              ),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: colors.borderSubtle),
      ],
    );
  }
}
