import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class BalanceCard extends StatelessWidget {
  final String nombre;
  final double balance;

  const BalanceCard({
    super.key,
    required this.nombre,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    final esPositivo = balance >= 0;
    final bgColor = esPositivo ? AppColors.greenBg : AppColors.redBg;
    final labelColor = esPositivo ? AppColors.greenText : AppColors.redText;
    final valueColor = esPositivo ? AppColors.greenTextDark : AppColors.redTextDark;
    final signo = esPositivo ? '+' : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nombre,
            style: TextStyle(fontSize: 13, color: labelColor),
          ),
          const SizedBox(height: 2),
          Text(
            '$signo${balance.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}