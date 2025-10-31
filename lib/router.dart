import 'package:flutter/widgets.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:go_router/go_router.dart';

import 'features/home/home_screen.dart';
import 'features/create_cashbook/create_cashbook_screen.dart';
import 'features/add_transaction/add_transaction_screen.dart';
import 'features/cashbook_detail/cashbook_detail_screen.dart';

GoRouter buildRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: 'home',
        pageBuilder: (context, state) => platformPage<void>(
          context: context,
          state: state,
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/cashbook/:id',
        name: 'cashbook-detail',
        pageBuilder: (context, state) {
          final id = int.tryParse(state.pathParameters['id'] ?? '');
          return platformPage<void>(
            context: context,
            state: state,
            child: CashbookDetailScreen(cashbookId: id ?? 0),
          );
        },
      ),
      GoRoute(
        path: '/cashbook/new',
        name: 'cashbook-new',
        pageBuilder: (context, state) => platformPage<void>(
          context: context,
          state: state,
          child: const CreateCashbookScreen(),
        ),
      ),
      GoRoute(
        path: '/transaction/new',
        name: 'transaction-new',
        pageBuilder: (context, state) => platformPage<void>(
          context: context,
          state: state,
          child: const AddTransactionScreen(),
        ),
      ),
      // Additional routes will be added in later tasks
    ],
  );
}

Page<T> platformPage<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  if (isMaterial(context)) {
    return MaterialPage<T>(key: state.pageKey, child: child);
  }
  return CupertinoPage<T>(key: state.pageKey, child: child);
}
