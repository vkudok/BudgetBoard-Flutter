import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/state/transactions_store.dart';
import 'package:budgetboard_1/widgets/transactions/transaction_form.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class CreateTransactionScreen extends StatelessWidget {
  const CreateTransactionScreen({super.key});

  Future<void> onSave(BuildContext context, TransactionSave info) async {
    try {
      await context.read<TransactionsStore>().createTransaction(info);
      if (!context.mounted) return;
      Navigator.pop(context);
    } on TransactionsRefreshException {
      if (!context.mounted) return;
      final messenger = ScaffoldMessenger.of(context);
      Navigator.pop(context);
      messenger.showSnackBar(
        const SnackBar(content: Text('Операция создана, но обновить список не удалось')),
      );
    } catch (error) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не удалось создать операцию: $error')),
      );
    }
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
