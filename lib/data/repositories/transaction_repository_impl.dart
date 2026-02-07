import 'package:habit_wallet/data/local/db/app_database.dart';
import 'package:habit_wallet/data/remote/api_client.dart';
import 'package:habit_wallet/domain/models/transaction.dart' as domain;
import 'package:drift/drift.dart';

class TransactionRepositoryImpl {
  final AppDatabase db;
  final ApiClient api;

  TransactionRepositoryImpl(this.db, this.api);

  Future<List<domain.Transaction>> getTransactions() async {
    final local = await db.getAllTransactions();

    if (local.isEmpty) {
      final remote = await api.fetchTransactions();

      for (var tx in remote) {
        await db.insertTransaction(
          TransactionsTableCompanion.insert(
            id: tx.id,
            amount: tx.amount,
            category: tx.category,
            ts: tx.ts,
            note: Value(tx.note),
          ),
        );
      }
      return remote;
    }

    // ✅ Convert Drift rows → Domain model
    return local.map((e) {
      return domain.Transaction(
        id: e.id,
        amount: e.amount,
        category: e.category,
        ts: e.ts,
        note: e.note,
        editedLocally: e.editedLocally,
      );
    }).toList();
  }
}
