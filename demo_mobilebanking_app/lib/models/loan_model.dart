/// Which icon a loan card should render.
enum LoanIcon { home, personal }

/// A loan summary shown on the home screen's "Loans & finance overview".
class LoanModel {
  final String title;
  final double outstanding;

  /// Fraction paid off so far, between 0.0 and 1.0.
  final double percentPaid;
  final LoanIcon icon;

  const LoanModel({
    required this.title,
    required this.outstanding,
    required this.percentPaid,
    required this.icon,
  });
}
