import 'package:flutter/material.dart';

class FinanceMenu extends StatelessWidget {
  const FinanceMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildItem(Icons.account_balance_wallet, '余额宝', Colors.orange),
          _buildItem(Icons.trending_up, '基金', Colors.redAccent),
          _buildItem(Icons.show_chart, '股票', Colors.blue),
          _buildItem(Icons.workspace_premium, '黄金', Colors.amber),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}
