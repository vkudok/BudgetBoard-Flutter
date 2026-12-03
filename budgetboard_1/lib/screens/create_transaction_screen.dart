import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/state/transactions_store.dart';
import 'package:budgetboard_1/widgets/transactions/transaction_form.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CreateTransactionScreen extends StatelessWidget {
  const CreateTransactionScreen({super.key});

  void onSave(BuildContext context, TransactionSave info) {
    context.read<TransactionsStore>().createTransaction(info);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return TransactionForm(
      title: 'Новая операция',
      type: TransactionFormType.create,
      onSave: (info) => onSave(context, info),
    );
  }
}
