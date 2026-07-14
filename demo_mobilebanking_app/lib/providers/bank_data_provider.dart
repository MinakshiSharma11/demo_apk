import 'package:flutter/material.dart';
import '../core/utils/formatters.dart';
import '../data/dummy_data.dart';
import '../models/account_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

/// Owns every piece of mutable banking state: the balance show/hide toggle,
/// live account balances, and the transaction ledger.
///
/// Accounts and transactions are seeded once from [DummyData] and then held
/// here as in-memory, mutable copies. This is what lets [transfer] actually
/// move money between accounts - and because every screen that displays a
/// balance (Home, CASA list/detail, Payments) reads through this same
/// [ChangeNotifier] instead of caching a snapshot, they all update together
/// the instant a transfer completes, with no manual "refresh" wiring needed.
class BankDataProvider extends ChangeNotifier {
  bool _showBalance = false;
  final List<AccountModel> _accounts = List<AccountModel>.from(DummyData.accounts);
  final List<TransactionModel> _transactions = List<TransactionModel>.from(DummyData.transactions);

  bool get showBalance => _showBalance;

  void toggleBalanceVisibility() {
    _showBalance = !_showBalance;
    notifyListeners();
  }

  List<AccountModel> accountsForUser(UserModel user) =>
      _accounts.where((a) => user.accountIds.contains(a.id)).toList();

  AccountModel accountById(String id) => _accounts.firstWhere((a) => a.id == id);

  double totalBalanceForUser(UserModel user) =>
      accountsForUser(user).fold<double>(0, (sum, a) => sum + a.balance);

  /// Most-recent-first ledger for a single account.
  List<TransactionModel> transactionsForAccount(String accountId) {
    return _transactions.where((t) => t.accountId == accountId).toList().reversed.toList();
  }

  /// Moves [amount] from [fromId] to [toId], updates both balances in
  /// place, and appends a matching debit/credit entry to each account's
  /// transaction history. Returns a user-facing error message on failure,
  /// or `null` on success.
  String? transfer({
    required String fromId,
    required String toId,
    required double amount,
    String remarks = '',
  }) {
    if (fromId == toId) return "From and to accounts can't be the same.";
    if (amount <= 0) return 'Enter a valid amount.';

    final fromIndex = _accounts.indexWhere((a) => a.id == fromId);
    final toIndex = _accounts.indexWhere((a) => a.id == toId);
    if (fromIndex == -1 || toIndex == -1) return 'Account not found.';

    final from = _accounts[fromIndex];
    final to = _accounts[toIndex];
    if (amount > from.balance) return 'Insufficient balance in the selected account.';

    _accounts[fromIndex] = from.copyWith(balance: from.balance - amount);
    _accounts[toIndex] = to.copyWith(balance: to.balance + amount);

    final note = remarks.trim();
    final today = Formatters.today();
    _transactions.add(TransactionModel(
      accountId: fromId,
      title: note.isEmpty ? 'Transfer to •••• $toId' : 'Transfer to •••• $toId · $note',
      date: today,
      amount: amount,
      isCredit: false,
    ));
    _transactions.add(TransactionModel(
      accountId: toId,
      title: note.isEmpty ? 'Transfer from •••• $fromId' : 'Transfer from •••• $fromId · $note',
      date: today,
      amount: amount,
      isCredit: true,
    ));

    notifyListeners();
    return null;
  }
}
