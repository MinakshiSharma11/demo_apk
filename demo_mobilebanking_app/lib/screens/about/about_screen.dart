import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../widgets/app_card.dart';
import '../../widgets/info_sheet.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
          AppCard(
            padding: AppDimensions.cardPaddingLarge,
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(color: colors.brandPrimary, borderRadius: BorderRadius.circular(16)),
                  child: const Icon(Icons.account_balance, color: Colors.white, size: 28),
                ),
                const SizedBox(height: 14),
                Text(AppConstants.appName, style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
                const SizedBox(height: 4),
                Text('Mobile Banking App · ${AppConstants.appVersion}', style: AppTextStyles.caption.copyWith(color: colors.fgTertiary)),
                const SizedBox(height: 14),
                Text(
                  'Northbridge Bank gives you a simple, secure way to check balances, review CASA accounts and move money between your own accounts — right from your phone.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.5, color: colors.fgTertiary, height: 1.6),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Text('Resources', style: AppTextStyles.h3.copyWith(color: colors.fgPrimary)),
          const SizedBox(height: 12),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.description_outlined, color: colors.fgTertiary),
                  title: Text('Terms of service', style: TextStyle(color: colors.fgPrimary, fontSize: 15)),
                  trailing: Icon(Icons.chevron_right, color: colors.fgTertiary, size: 18),
                  onTap: () => InfoSheet.show(
                    context,
                    icon: Icons.description_outlined,
                    title: 'Terms of service',
                    message: 'Our full terms of service will be viewable in-app in an upcoming release. Please check back soon.',
                  ),
                ),
                Divider(height: 1, color: colors.borderSubtle, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.shield_outlined, color: colors.fgTertiary),
                  title: Text('Privacy policy', style: TextStyle(color: colors.fgPrimary, fontSize: 15)),
                  trailing: Icon(Icons.chevron_right, color: colors.fgTertiary, size: 18),
                  onTap: () => InfoSheet.show(
                    context,
                    icon: Icons.shield_outlined,
                    title: 'Privacy policy',
                    message: 'Our privacy policy will be viewable in-app in an upcoming release. Please check back soon.',
                  ),
                ),
                Divider(height: 1, color: colors.borderSubtle, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.support_agent_outlined, color: colors.fgTertiary),
                  title: Text('Contact support', style: TextStyle(color: colors.fgPrimary, fontSize: 15)),
                  trailing: Icon(Icons.chevron_right, color: colors.fgTertiary, size: 18),
                  onTap: () => InfoSheet.show(
                    context,
                    icon: Icons.support_agent_outlined,
                    iconBg: colors.successBg,
                    iconColor: colors.successFg,
                    title: "We're here to help",
                    message: 'Reach our support team anytime at ${AppConstants.supportPhone}. '
                        'Our lines are open 24/7 for account and transaction queries.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
