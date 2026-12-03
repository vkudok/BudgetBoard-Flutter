import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:budgetboard_1/services/transaction.service.dart';
import 'package:material_ui/material_ui.dart';

class TransactionsRefreshException implements Exception {
  const TransactionsRefreshException();
}

class TransactionsStore extends ChangeNotifier {
  List<Transaction> transactionData = [];
  final transactionService = TransactionService();

  Future<void> getTransctions() async {
    transactionData = await transactionService.getTransactions();
    notifyListeners();
  }

  Future<void> deleteTransaction(String transactionId) async {
    await transactionService.deleteTransaction(transactionId);
    await _refreshAfterChange();
  }

  Future<void> createTransaction(TransactionSave data) async {
    await transactionService.createTransaction(data);
    await _refreshAfterChange();
  }

  Future<void> _refreshAfterChange() async {
    try {
      await getTransctions();
    } catch (_) {
      throw const TransactionsRefreshException();
    }
  }
}
