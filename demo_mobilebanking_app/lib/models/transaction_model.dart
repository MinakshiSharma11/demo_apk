/// A single ledger entry (credit or debit) against an account.
class TransactionModel {
  final String accountId;
  final String title;
  final String date;
  final double amount;
  final bool isCredit;

  const TransactionModel({
    required this.accountId,
    required this.title,
    required this.date,
    required this.amount,
    required this.isCredit,
  });
}
