import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/widgets/transactions/transaction_form.dart';
import 'package:material_ui/material_ui.dart';

class EditTransactionScreen extends StatelessWidget {
  const EditTransactionScreen({super.key, required this.transaction});
  final Transaction transaction;

  Future<void> onSave(TransactionSave info) async {}

  @override
  Widget build(BuildContext context) {
    return TransactionForm(
      title: 'Редактировать',
      type: TransactionFormType.edit,
      transaction: transaction,
      onSave: onSave
    );
  }
}
