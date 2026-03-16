import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/providers/core_providers.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'database/seed_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ko');
  runApp(const ProviderScope(child: RefecoApp()));
}

class RefecoApp extends ConsumerWidget {
  const RefecoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final db = ref.watch(appDatabaseProvider);

    // 앱 시작 시 시드 데이터 초기화
    _initSeedData(db);

    return MaterialApp.router(
      title: 'ReFeco',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }

  void _initSeedData(dynamic db) async {
    try {
      await seedDatabase(db);
      await seedDevData(db);
    } catch (e) {
      debugPrint('시드 데이터 초기화 오류: $e');
    }
  }
}
