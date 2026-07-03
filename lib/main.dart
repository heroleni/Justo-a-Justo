import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'router/app.router.dart';

void main() {
  runApp(
    const ProviderScope(
      child: SplitExpensesApp(),
    ),
  );
}

class SplitExpensesApp extends ConsumerWidget {
  const SplitExpensesApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Split Expenses',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFFD4537E),
        scaffoldBackgroundColor: const Color(0xFFF7F5F2),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}