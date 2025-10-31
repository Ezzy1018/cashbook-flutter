import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../data/cashbook_repository.dart';
import '../../data/transaction_repository.dart';
import '../../models/cashbook.dart';
import '../../models/transaction.dart';

final cashbookDetailProvider = FutureProvider.family<Cashbook?, int>((ref, id) async {
  final repo = CashbookRepository();
  return repo.getCashbook(id);
});

final transactionsForCashbookProvider = FutureProvider.family<List<CashTransaction>, int>((ref, id) async {
  final repo = TransactionRepository();
  return repo.getTransactions(id, limit: 200);
});
