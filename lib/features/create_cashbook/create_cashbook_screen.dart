import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../data/cashbook_repository.dart';
import '../home/home_controller.dart';

class CreateCashbookScreen extends ConsumerStatefulWidget {
  const CreateCashbookScreen({super.key});

  @override
  ConsumerState<CreateCashbookScreen> createState() => _CreateCashbookScreenState();
}

class _CreateCashbookScreenState extends ConsumerState<CreateCashbookScreen> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      await showOkAlertDialog(context: context, title: 'Validation', message: 'Please enter a cashbook name');
      return;
    }

    setState(() => _loading = true);
    try {
      final repo = CashbookRepository();
      await repo.createCashbook(name: name, description: _descCtrl.text.trim());
      // refresh home list
      ref.invalidate(cashbooksProvider);
      if (isMaterial(context)) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cashbook created')));
      }
      if (context.mounted) context.pop();
    } catch (e) {
      await showOkAlertDialog(context: context, title: 'Error', message: e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PlatformScaffold(
      appBar: PlatformAppBar(
        title: const Text('New Cashbook'),
        trailingActions: <Widget>[
          PlatformIconButton(
            onPressed: _loading ? null : _save,
            icon: Icon(context.platformIcons.checkMark),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Cashbook name',
                hintText: 'e.g. Personal Expenses',
              ),
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descCtrl,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
              ),
            ),
            const SizedBox(height: 24),
            PlatformFilledButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}
