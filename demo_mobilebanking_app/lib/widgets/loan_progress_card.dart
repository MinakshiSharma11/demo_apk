import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/formatters.dart';
import '../models/loan_model.dart';
import 'app_card.dart';

/// A single loan summary row with an icon, outstanding amount and progress
/// bar, shown in the Home screen's "Loans & finance overview" section.
class LoanProgressCard extends StatelessWidget {
  final LoanModel loan;
  final VoidCallback onTap;

  const LoanProgressCard({super.key, required this.loan, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isHome = loan.icon == LoanIcon.home;
    final iconBg = isHome ? colors.brand25 : colors.successBg;
    final iconColor = isHome ? colors.brandPrimary : colors.successFg;
    final barColor = _progressColor(loan.percentPaid, colors);

    return AppCard(
      margin: const EdgeInsets.only(bottom: 12),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(AppRadius.sm)),
                child: Icon(isHome ? Icons.house_outlined : Icons.credit_card_outlined, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(loan.title, style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
                    const SizedBox(height: 2),
                    Text(
                      'Outstanding · ${Formatters.currency(loan.outstanding, showDecimals: false)}',
                      style: AppTextStyles.caption.copyWith(color: colors.fgTertiary),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('${(loan.percentPaid * 100).round()}%', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: colors.fgSecondary)),
                  Text('paid', style: AppTextStyles.caption.copyWith(color: colors.fgTertiary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: LinearProgressIndicator(
              value: loan.percentPaid,
              minHeight: 6,
              backgroundColor: colors.surface3,
              valueColor: AlwaysStoppedAnimation(barColor),
            ),
          ),
        ],
      ),
    );
  }
  Color _progressColor(double percent, AppColors colors) {
  if (percent >= 0.66) return colors.successFg;   // more than 66
  if (percent >= 0.33) return colors.warningFg;   // 33-65
  return colors.errorFg;                          // less than 33
}
}
