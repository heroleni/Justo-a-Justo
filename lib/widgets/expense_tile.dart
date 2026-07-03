import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../utils/app_colors.dart';

class ExpenseTile extends StatelessWidget {
  final Expense expense;

  const ExpenseTile({super.key, required this.expense});

  // Asigna un color e ícono según palabras clave en el nombre del gasto
  Map<String, dynamic> _getStyle() {
    final nombre = expense.nombre.toLowerCase();
    if (nombre.contains('super') || nombre.contains('comida') || nombre.contains('mercado')) {
      return {'color': AppColors.coral, 'textColor': AppColors.coralDark, 'icon': Icons.kitchen};
    } else if (nombre.contains('gasolina') || nombre.contains('uber') || nombre.contains('taxi')) {
      return {'color': AppColors.pinkLight, 'textColor': AppColors.pinkDark, 'icon': Icons.directions_car};
    } else if (nombre.contains('cena') || nombre.contains('restaurante') || nombre.contains('pizza')) {
      return {'color': AppColors.amber, 'textColor': AppColors.amberDark, 'icon': Icons.restaurant};
    }
    return {'color': AppColors.pinkLight, 'textColor': AppColors.pinkDark, 'icon': Icons.receipt_long};
  }

  @override
  Widget build(BuildContext context) {
    final style = _getStyle();

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: style['color'],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(style['icon'], size: 18, color: style['textColor']),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.nombre,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Pagó ${expense.pagadoPor}',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Text(
            '\$${expense.monto.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}