import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../data/cashbook_repository.dart';
import '../../models/cashbook.dart';

final cashbookRepositoryProvider = Provider<CashbookRepository>((ref) {
  return CashbookRepository();
});

final cashbooksProvider = FutureProvider<List<Cashbook>>((ref) async {
  final repo = ref.read(cashbookRepositoryProvider);
  return repo.getCashbooks();
});
