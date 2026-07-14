import '../models/account_model.dart';
import '../models/loan_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

/// The single source of truth for every piece of demo data used across the
/// app: login credentials, linked accounts, transaction history and loan
/// summaries.
///
/// This is intentionally the *only* file with hardcoded data. When this
/// phase is ready to talk to a real backend, replace the bodies of the
/// static methods below with API calls - nothing in `screens/` or
/// `widgets/` needs to change, since they only ever go through
/// [DummyData]'s methods.
class DummyData {
  DummyData._();

  // ---------------------------------------------------------------------
  // Login directory - username, password and linked account IDs.
  // ---------------------------------------------------------------------
  static const List<UserModel> users = [
    UserModel(
      username: 'rahul.mehta',
      password: 'Passw0rd!',
      fullName: 'Rahul Mehta',
      email: 'rahul.mehta@example.com',
      mobile: '+91 98765 43210',
      accountIds: ['8842', '3310', '5127'],
    ),
    UserModel(
      username: 'demo',
      password: 'demo123',
      fullName: 'Demo User',
      email: 'demo.user@example.com',
      mobile: '+91 90000 00000',
      accountIds: ['8842', '3310'],
    ),
  ];

  // ---------------------------------------------------------------------
  // CASA accounts.
  // ---------------------------------------------------------------------
  static const List<AccountModel> accounts = [
    AccountModel(
      id: '8842',
      type: 'Savings Account',
      number: '4021 0098 8842',
      balance: 245000.00,
      ifsc: 'NBRB0001234',
      branch: 'MG Road, Bengaluru',
      isPrimary: true,
    ),
    AccountModel(
      id: '3310',
      type: 'Salary Account',
      number: '4021 0071 3310',
      balance: 68500.00,
      ifsc: 'NBRB0001234',
      branch: 'MG Road, Bengaluru',
    ),
    AccountModel(
      id: '5127',
      type: 'Kids Fund Account',
      number: '4021 0055 5127',
      balance: 12000.00,
      ifsc: 'NBRB0004567',
      branch: 'Indiranagar, Bengaluru',
    ),
  ];

  // ---------------------------------------------------------------------
  // Recent transactions per account.
  // ---------------------------------------------------------------------
  static const List<TransactionModel> transactions = [
    TransactionModel(accountId: '8842', title: 'Salary credit', date: '03 Jul 2026', amount: 82000, isCredit: true),
    TransactionModel(accountId: '8842', title: 'Electricity bill', date: '01 Jul 2026', amount: 2140, isCredit: false),
    TransactionModel(accountId: '8842', title: 'Grocery store', date: '28 Jun 2026', amount: 3260, isCredit: false),
    TransactionModel(accountId: '8842', title: 'Interest earned', date: '25 Jun 2026', amount: 410, isCredit: true),
    TransactionModel(accountId: '3310', title: 'Salary credit', date: '01 Jul 2026', amount: 68500, isCredit: true),
    TransactionModel(accountId: '3310', title: 'Mobile recharge', date: '27 Jun 2026', amount: 599, isCredit: false),
    TransactionModel(accountId: '5127', title: 'Fund deposit', date: '15 Jun 2026', amount: 5000, isCredit: true),
    TransactionModel(accountId: '5127', title: 'Toy store', date: '02 Jun 2026', amount: 850, isCredit: false),
  ];

  // ---------------------------------------------------------------------
  // Loans & finance overview.
  // ---------------------------------------------------------------------
  static const List<LoanModel> loans = [
    LoanModel(title: 'Home Loan', outstanding: 1842000, percentPaid: 0.62, icon: LoanIcon.home),
    LoanModel(title: 'Personal Loan', outstanding: 120500, percentPaid: 0.85, icon: LoanIcon.personal),
  ];

  /// Validates login credentials against the demo user directory.
  /// Returns the matching [UserModel], or `null` if the credentials are
  /// wrong.
  static UserModel? findUser(String username, String password) {
    for (final user in users) {
      if (user.username.toLowerCase() == username.trim().toLowerCase() && user.password == password) {
        return user;
      }
    }
    return null;
  }

  // Note: account/transaction lookups (accountsForUser, accountById,
  // transactionsForAccount) intentionally live on [BankDataProvider], not
  // here - that provider holds the *mutable* in-memory copies that actually
  // change when a transfer happens. Reading through these static seed
  // lists directly would show stale balances after a transfer.
}
