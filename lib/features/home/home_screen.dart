import 'package:flutter/material.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import 'home_controller.dart';
import '../../models/cashbook.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PlatformScaffold(
      appBar: PlatformAppBar(
        title: const Text('Cashbooks'),
        trailingActions: <Widget>[
          PlatformIconButton(
            onPressed: () => GoRouter.of(context).push('/cashbook/new'),
            icon: Icon(context.platformIcons.add),
          ),
        ],
      ),
      body: PlatformWidget(
        material: (_, __) => _AndroidHomeList(ref: ref),
        cupertino: (_, __) => _IOSHomeList(ref: ref),
      ),
      material: (_, __) => MaterialScaffoldData(
        floatingActionButton: FloatingActionButton(
          onPressed: () => GoRouter.of(context).push('/transaction/new'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class _AndroidHomeList extends StatelessWidget {
  final WidgetRef ref;
  const _AndroidHomeList({required this.ref});

  @override
  Widget build(BuildContext context) {
    final asyncCashbooks = ref.watch(cashbooksProvider);
    final currency = NumberFormat.currency(symbol: '\u001F4B0');
    return RefreshIndicator(
      onRefresh: () async => ref.refresh(cashbooksProvider.future),
      child: asyncCashbooks.when(
        data: (list) => list.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: 48),
                  Center(child: Text('No cashbooks yet')),
                ],
              )
            : ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemBuilder: (context, index) {
            final cb = list[index];
            return ListTile(
              title: Text(cb.name),
              subtitle: Text('${cb.transactionCount} transactions • ${_formatBalance(cb)}'),
              onTap: () => GoRouter.of(context).push('/cashbook/${cb.id}'),
            );
          },
          separatorBuilder: (_, __) => const Divider(height: 0),
          itemCount: list.length,
        ),
        loading: () => ListView(
          children: const [
            SizedBox(height: 24),
            Center(child: CircularProgressIndicator()),
          ],
        ),
        error: (e, st) => ListView(
          children: [
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.error_outline),
              title: const Text('Failed to load'),
              subtitle: Text(e.toString()),
            ),
          ],
        ),
      ),
    );
  }

  String _formatBalance(Cashbook cb) {
    final sign = cb.balance >= 0 ? '' : '-';
    return '\u001F4B2 $sign${cb.balance.abs().toStringAsFixed(2)}';
  }
}

class _IOSHomeList extends StatelessWidget {
  final WidgetRef ref;
  const _IOSHomeList({required this.ref});

  @override
  Widget build(BuildContext context) {
    final asyncCashbooks = ref.watch(cashbooksProvider);
    return CustomScrollView(
      slivers: [
        const CupertinoSliverRefreshControl(),
        SliverFillRemaining(
          hasScrollBody: true,
          child: asyncCashbooks.when(
            data: (list) => list.isEmpty
                ? ListView(
                    children: const [
                      SizedBox(height: 48),
                      Center(child: Text('No cashbooks yet')),
                    ],
                  )
                : ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                final cb = list[index];
                return Column(
                  children: [
                    ListTile(
                      title: Text(cb.name),
                      subtitle: Text('${cb.transactionCount} transactions • ${_formatBalance(cb)}'),
                      onTap: () => GoRouter.of(context).push('/cashbook/${cb.id}'),
                    ),
                    const Divider(height: 0),
                  ],
                );
              },
              separatorBuilder: (_, __) => const SizedBox.shrink(),
              itemCount: list.length,
            ),
            loading: () => const Center(child: CupertinoActivityIndicator()),
            error: (e, st) => ListView(
              children: [
                const SizedBox(height: 24),
                ListTile(
                  leading: Icon(context.platformIcons.error),
                  title: const Text('Failed to load'),
                  subtitle: Text(e.toString()),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatBalance(Cashbook cb) {
    final sign = cb.balance >= 0 ? '' : '-';
    return '\u001F4B2 $sign${cb.balance.abs().toStringAsFixed(2)}';
  }
}
