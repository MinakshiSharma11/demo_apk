import 'package:flutter/material.dart';
import '../../core/state/change_notifier_provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/formatters.dart';
import '../../models/account_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bank_data_provider.dart';
import '../../widgets/app_toast.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/transfer_confirm_dialog.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  final _amountController = TextEditingController();
  final _remarksController = TextEditingController();

  // Selected accounts are tracked by id, not by AccountModel snapshot - the
  // model is immutable, so a snapshot taken before a transfer would still
  // show the pre-transfer balance. Re-resolving the id against the live
  // list from BankDataProvider on every build keeps this screen accurate
  // even for a second transfer right after the first.
  String? _fromId;
  String? _toId;
  String? _amountError;
  bool _initialized = false;

  @override
  void dispose() {
    _amountController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  void _ensureSelection(List<AccountModel> accounts) {
    if (_initialized || accounts.isEmpty) return;
    _fromId = accounts.first.id;
    _toId = accounts.length > 1 ? accounts[1].id : accounts.first.id;
    _initialized = true;
  }

  AccountModel _resolve(List<AccountModel> accounts, String? id, AccountModel fallback) {
    if (id == null) return fallback;
    for (final a in accounts) {
      if (a.id == id) return a;
    }
    return fallback;
  }

  void _validateAmount(AccountModel from) {
    final text = _amountController.text;
    if (text.isEmpty) {
      setState(() => _amountError = null);
      return;
    }
    final amount = double.tryParse(text);
    final invalid = amount == null || amount <= 0 || amount > from.balance;
    setState(
      () => _amountError = invalid
          ? 'Enter a valid amount within your account balance.'
          : null,
    );
  }

  /// Picking "From account" to be the account that's currently selected as
  /// "To" swaps the two instead of leaving both pointing at the same
  /// account - without this, the user would have to notice the collision
  /// themselves and go fix "To" manually (or get blocked at Review time).
  void _handleFromChanged(AccountModel? value) {
    if (value == null) return;
    setState(() {
      if (value.id == _toId) {
        _toId = _fromId;
      }
      _fromId = value.id;
    });
    _validateAmount(value);
  }

  /// Mirror of [_handleFromChanged] for the "To account" field.
  void _handleToChanged(AccountModel? value) {
    if (value == null) {
      setState(() => _toId = null);
      return;
    }
    setState(() {
      if (value.id == _fromId) {
        _fromId = _toId;
      }
      _toId = value.id;
    });
  }

  void _handleReview(BankDataProvider bankData, AccountModel from, AccountModel to) {
    if (from.id == to.id) {
      AppToast.show(context, "From and to accounts can't be the same", type: ToastType.error);
      return;
    }

    final amount = double.tryParse(_amountController.text);
    if (amount == null || amount <= 0 || amount > from.balance) {
      setState(
        () => _amountError = 'Enter a valid amount within your account balance.',
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => TransferConfirmDialog(
        amount: amount,
        fromMasked: from.maskedNumber,
        toMasked: to.maskedNumber,
        onConfirm: () => _confirmTransfer(bankData, from.id, to.id, amount),
      ),
    );
  }

  void _confirmTransfer(BankDataProvider bankData, String fromId, String toId, double amount) {
    final remarks = _remarksController.text.trim();
    // This is what actually moves the money: it updates both account
    // balances in BankDataProvider and calls notifyListeners(), so Home,
    // CASA list/detail and this dropdown all pick up the new balances
    // immediately.
    final error = bankData.transfer(fromId: fromId, toId: toId, amount: amount, remarks: remarks);

    if (error != null) {
      AppToast.show(context, error, type: ToastType.error);
      return;
    }

    _amountController.clear();
    _remarksController.clear();
    setState(() => _amountError = null);
    AppToast.show(
      context,
      'Transfer of ${Formatters.currency(amount)} successful',
      type: ToastType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final auth = ChangeNotifierProvider.of<AuthProvider>(context, listen: false);
    final bankData = ChangeNotifierProvider.of<BankDataProvider>(context); // listen: true
    final accounts = bankData.accountsForUser(auth.currentUser!);

    if (accounts.isEmpty) {
      return const Center(child: Text('No accounts available'));
    }

    _ensureSelection(accounts);
    final fromAccount = _resolve(accounts, _fromId, accounts.first);
    final toAccount = _resolve(accounts, _toId, accounts.length > 1 ? accounts[1] : accounts.first);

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
          Text(
            'OWN ACCOUNT TRANSFER',
            style: AppTextStyles.caption.copyWith(
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: colors.fgTertiary,
            ),
          ),
          const SizedBox(height: 14),
          _AccountDropdownField(
            label: 'From account',
            value: fromAccount,
            accounts: accounts,
            onChanged: _handleFromChanged,
          ),
          const SizedBox(height: 16),
          _AccountDropdownField(
            label: 'To account',
            value: toAccount,
            accounts: accounts,
            onChanged: _handleToChanged,
          ),
          const SizedBox(height: 16),
          Text(
            'Amount (₹)',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.fgSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: AppDimensions.inputHeight,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: _amountError != null
                      ? colors.errorFg
                      : colors.borderDefault,
                  width: 1.5,
                ),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.currency_rupee, size: 18, color: colors.fgTertiary),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (_) => _validateAmount(fromAccount),
                    style: TextStyle(fontSize: 15, color: colors.fgPrimary),
                    decoration: const InputDecoration(
                      hintText: '0.00',

                      isDense: true,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,

                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,

                      filled: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_amountError != null) ...[
            const SizedBox(height: 6),
            Text(
              _amountError!,
              style: TextStyle(color: colors.errorFg, fontSize: 12),
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'Remarks (optional)',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.fgSecondary,
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: AppDimensions.inputHeight,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: colors.borderDefault, width: 1.5),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.edit_outlined, size: 18, color: colors.fgTertiary),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _remarksController,
                    style: TextStyle(fontSize: 15, color: colors.fgPrimary),
                    decoration: const InputDecoration(
                      hintText: 'e.g. Monthly savings',

                      isDense: true,
                      isCollapsed: true,
                      contentPadding: EdgeInsets.zero,

                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,

                      filled: false,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Review transfer',
            onPressed: () => _handleReview(bankData, fromAccount, toAccount),
          ),
        ],
      ),
    );
  }
}

class _AccountDropdownField extends StatelessWidget {
  final String label;
  final AccountModel value;
  final List<AccountModel> accounts;
  final ValueChanged<AccountModel?> onChanged;

  const _AccountDropdownField({
    required this.label,
    required this.value,
    required this.accounts,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: colors.fgSecondary,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: AppDimensions.inputHeight,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colors.borderDefault, width: 1.5),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.account_balance_outlined,
                size: 18,
                color: colors.fgTertiary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<AccountModel>(
                    value: value,
                    isExpanded: true,
                    items: accounts
                        .map(
                          (a) => DropdownMenuItem(
                            value: a,
                            child: Text(
                              '${a.type} ${a.maskedNumber} (${Formatters.currency(a.balance)})',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: colors.fgPrimary,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: onChanged,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}