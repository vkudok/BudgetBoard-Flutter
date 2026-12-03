import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/services/transaction.service.dart';
import 'package:material_ui/material_ui.dart';

class TransactionsStore extends ChangeNotifier {
  List<Transaction> transactionData = [];
  final transactionService = TransactionService();

  Future<void> getTransctions() async {
    try {
      transactionData = await transactionService.getTransactions();
      notifyListeners();
    } catch (err) {
      debugPrint('Ошибка загрузки: $err');
    }
  }

  Future<void> deleteTransaction(String transactionId) async {
    try {
      await transactionService.deleteTransaction(transactionId);
      getTransctions();
    } catch (err) {
      debugPrint('Ошибка удаления: $err');
    }
  }

  Future<void> createTransaction(
    TransactionSave data
  ) async {
    try {
      await transactionService.createTransaction(data);
      getTransctions();
    } catch (err) {
      debugPrint('Ошибка удаления: $err');
    }
  }
}
