import 'package:flutter/material.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_dimensions.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bank_data_provider.dart';
import '../../widgets/account_list_card.dart';
import 'casa_detail_screen.dart';

class CasaListScreen extends StatelessWidget {
  const CasaListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = ChangeNotifierProvider.of<AuthProvider>(context, listen: false);
    final bankData = ChangeNotifierProvider.of<BankDataProvider>(context); // listen: true
    final user = auth.currentUser!;
    final accounts = bankData.accountsForUser(user);

    return Scaffold(
      appBar: AppBar(title: const Text('CASA Accounts')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              '${accounts.length} accounts linked to your profile',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ),
          for (final account in accounts)
            AccountListCard(
              account: account,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => CasaDetailScreen(accountId: account.id)),
              ),
            ),
        ],
      ),
    );
  }
}
