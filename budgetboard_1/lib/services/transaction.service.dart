import 'dart:convert';

import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class TransactionService {
  Future<List<Transaction>> getTransactions() async {
    final response = await http.get(Uri.parse('$baseUrl/transactions'));

    final jsonList = jsonDecode(response.body) as List<dynamic>;

    if (response.statusCode != 200) {
      throw Exception('Не удалось получить данные');
    }

    return jsonList
        .map((item) => Transaction.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteTransaction(String transactionId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/transactions/$transactionId'),
    );

    if (response.statusCode != 204) {
      throw Exception('Не удалось получить данные');
    }
  }

  Future<Transaction> createTransaction(
    TransactionSave data
  ) async {
    final amount = double.tryParse(data.amount.trim().replaceAll(',', '.'));

    if (amount == null || !amount.isFinite || amount <= 0) {
      throw Exception('Введите сумму больше нуля');
    }

    final date = data.date;
    if (date == null) {
      throw Exception('Выберите дату');
    }

    final response = await http.post(
      Uri.parse('$baseUrl/transactions'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'type': data.type.name,
        'amount': amount,
        'category': data.category,
        'date': DateFormat('yyyy-MM-dd').format(date),
        'comment': data.comment,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception(
        'Не удалось создать операцию. Код: ${response.statusCode}',
      );
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return Transaction.fromJson(json);
  }
}
