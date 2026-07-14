import 'package:flutter/material.dart';
import '../models/quick_action_model.dart';

class DashboardProvider extends ChangeNotifier {
  final List<QuickActionModel> _quickActions = [
    const QuickActionModel(
      type: QuickActionType.transfer,
      label: 'Transfer',
      icon: Icons.compare_arrows,
    ),
    const QuickActionModel(
      type: QuickActionType.accounts,
      label: 'Accounts',
      icon: Icons.account_balance_outlined,
    ),
    const QuickActionModel(
      type: QuickActionType.statement,
      label: 'Statement',
      icon: Icons.description_outlined,
    ),
    const QuickActionModel(
      type: QuickActionType.support,
      label: 'Support',
      icon: Icons.headset_mic_outlined,
    ),
  ];

  List<QuickActionModel> get quickActions =>
      List.unmodifiable(_quickActions);

  void reorder(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex--;
    }

    final item = _quickActions.removeAt(oldIndex);
    _quickActions.insert(newIndex, item);

    notifyListeners();
  }
}