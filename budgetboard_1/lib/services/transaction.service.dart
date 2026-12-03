import 'dart:convert';

import 'package:budgetboard_1/models/transaction.model.dart';
import 'package:http/http.dart' as http;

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
}
