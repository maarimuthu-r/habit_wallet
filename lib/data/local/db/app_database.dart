import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

// ✅ Drift table (NOT a domain model)
class TransactionsTable extends Table {
  TextColumn get id => text()();
  RealColumn get amount => real()();
  TextColumn get category => text()();
  DateTimeColumn get ts => dateTime()();
  TextColumn get note => text().nullable()();
  BoolColumn get editedLocally =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [TransactionsTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<TransactionsTableData>> getAllTransactions() =>
      select(transactionsTable).get();

  Future insertTransaction(TransactionsTableCompanion tx) =>
      into(transactionsTable).insert(tx);

  Future updateTransaction(TransactionsTableCompanion tx) =>
      update(transactionsTable).replace(tx);
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'habit_wallet.sqlite'));
    return NativeDatabase(file);
  });
}
