import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:habit_wallet/domain/models/transaction.dart';

class ApiClient {
  final baseUrl = "http://localhost:3000";

  Future<List<Transaction>> fetchTransactions() async {
    final res = await http.get(Uri.parse("$baseUrl/transactions"));

    final List list = jsonDecode(res.body);
    return list.map((e) => Transaction.fromJson(e)).toList();
  }
}
