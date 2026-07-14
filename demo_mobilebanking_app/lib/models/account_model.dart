/// A CASA (Current / Savings Account) held by a customer.
class AccountModel {
  /// Last 4 digits of the account number - used as a short identifier and
  /// for display masking (e.g. "•••• 8842").
  final String id;

  final String type;
  final String number;
  final double balance;
  final String ifsc;
  final String branch;
  final bool isPrimary;

  const AccountModel({
    required this.id,
    required this.type,
    required this.number,
    required this.balance,
    required this.ifsc,
    required this.branch,
    this.isPrimary = false,
  });

  String get maskedNumber => '•••• $id';

  /// Returns a copy with [balance] replaced. Used by [BankDataProvider] to
  /// apply a transfer without ever mutating a field directly (the model
  /// itself stays immutable).
  AccountModel copyWith({double? balance}) {
    return AccountModel(
      id: id,
      type: type,
      number: number,
      balance: balance ?? this.balance,
      ifsc: ifsc,
      branch: branch,
      isPrimary: isPrimary,
    );
  }
}
