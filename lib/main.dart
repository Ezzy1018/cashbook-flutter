import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_platform_widgets/flutter_platform_widgets.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'router.dart';
import 'services/supabase_client.dart';
import 'theme/app_theme.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load environment variables from .env
  await dotenv.load(fileName: '.env', isOptional: true);
  // Initialize Supabase (no-op if vars missing; handled inside)
  await SupabaseService.initialize();
}

void main() {
  runZonedGuarded(() async {
    await bootstrap();
    runApp(const ProviderScope(child: CashbookApp()));
  }, (error, stack) {
    // In production consider forwarding to crash reporting
    debugPrint('Uncaught error: $error');
  });
}

class CashbookApp extends ConsumerWidget {
  const CashbookApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = buildRouter();
    return PlatformApp.router(
      title: 'Cashbook',
      debugShowCheckedModeBanner: false,
      material: (_, __) => MaterialAppRouterData(theme: buildMaterialTheme()),
      cupertino: (_, __) => CupertinoAppRouterData(theme: buildCupertinoTheme()),
      routerConfig: router,
    );
  }
}
