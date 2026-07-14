import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_dimensions.dart';
import '../core/theme/app_text_styles.dart';
import '../core/utils/formatters.dart';

/// The "Confirm transfer" dialog shown before an own-account transfer is
/// submitted, showing the amount and masked from/to account numbers.
class TransferConfirmDialog extends StatelessWidget {
  final double amount;
  final String fromMasked;
  final String toMasked;
  final VoidCallback onConfirm;

  const TransferConfirmDialog({
    super.key,
    required this.amount,
    required this.fromMasked,
    required this.toMasked,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Dialog(
      backgroundColor: colors.surface0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(color: colors.brandSubtle, shape: BoxShape.circle),
              child: Icon(Icons.swap_horiz, color: colors.brandPrimary, size: 26),
            ),
            const SizedBox(height: 14),
            Text('Confirm transfer', style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
            const SizedBox(height: 6),
            Text("You're about to transfer", style: TextStyle(fontSize: 13.5, color: colors.fgTertiary)),
            const SizedBox(height: 8),
            Text(Formatters.currency(amount), style: AppTextStyles.h1.copyWith(color: colors.fgPrimary)),
            const SizedBox(height: 8),
            Text(
              'from $fromMasked to $toMasked',
              style: TextStyle(fontSize: 13.5, color: colors.fgTertiary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: colors.surface1,
                      foregroundColor: colors.fgPrimary,
                      side: BorderSide(color: colors.borderDefault),
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      onConfirm();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors.brandPrimary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.sm)),
                    ),
                    child: const Text('Confirm'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
