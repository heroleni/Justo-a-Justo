import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/expense.dart';

const personas = ['Ana', 'Luis', 'Carla', 'Pedro'];

class ExpensesNotifier extends Notifier<List<Expense>> {
  @override
  List<Expense> build() => [];

  void agregarGasto(Expense gasto) {
    state = [...state, gasto];
  }
}

final expensesProvider =
NotifierProvider<ExpensesNotifier, List<Expense>>(
  ExpensesNotifier.new,
);

// Balance derivado: se recalcula automáticamente cuando cambia expensesProvider
final balancesProvider = Provider<Map<String, double>>((ref) {
  final gastos = ref.watch(expensesProvider);

  if (gastos.isEmpty) {
    return {for (var p in personas) p: 0.0};
  }

  final totalGastado = gastos.fold(0.0, (sum, g) => sum + g.monto);
  final promedio = totalGastado / personas.length;

  final Map<String, double> pagadoPorPersona = {
    for (var p in personas) p: 0.0,
  };

  for (var gasto in gastos) {
    pagadoPorPersona[gasto.pagadoPor] =
        (pagadoPorPersona[gasto.pagadoPor] ?? 0) + gasto.monto;
  }

  return {
    for (var p in personas) p: pagadoPorPersona[p]! - promedio,
  };
});