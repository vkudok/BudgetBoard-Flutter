import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/screens/edit_transaction_screen.dart';
import 'package:budgetboard_1/services/transaction.service.dart';
import 'package:budgetboard_1/state/transactions_store.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class OperationActions extends StatelessWidget {
  OperationActions({super.key, required this.transaction});
  final Transaction transaction;
  final transactionService = TransactionService();

  void onEdit(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditTransactionScreen()),
    );
  }

  void onDelete(String transactionId, BuildContext context) {
    context.read<TransactionsStore>().deleteTransaction(transactionId);
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case 'edit':
            onEdit(context);
            break;
          case 'delete':
            onDelete(transaction.id, context);
            break;
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'edit', child: Text('Редактировать')),
        const PopupMenuItem(value: 'delete', child: Text('Удалить')),
      ],
    );
  }
}
