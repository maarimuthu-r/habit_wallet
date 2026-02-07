import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:habit_wallet/data/repositories/transaction_repository_impl.dart';
import 'package:habit_wallet/domain/models/transaction.dart';

abstract class TransactionEvent {}
class LoadTransactions extends TransactionEvent {}

abstract class TransactionState {}
class TxLoading extends TransactionState {}
class TxLoaded extends TransactionState {
  final List<Transaction> transactions;
  TxLoaded(this.transactions);
}
class TxError extends TransactionState {}

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final TransactionRepositoryImpl repo;

  TransactionBloc(this.repo) : super(TxLoading()) {
    on<LoadTransactions>((event, emit) async {
      emit(TxLoading());
      try {
        final txs = await repo.getTransactions();
        emit(TxLoaded(txs));
      } catch (_) {
        emit(TxError());
      }
    });
  }
}
