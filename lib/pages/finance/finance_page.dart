import 'package:flutter/material.dart';
import 'widgets/finance_header.dart';
import 'widgets/finance_menu.dart';

class FinancePage extends StatelessWidget {
  const FinancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('理财'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const FinanceHeader(),
            const SizedBox(height: 1),
            const FinanceMenu(),
            const SizedBox(height: 10),
            _buildMarketSection(),
            const SizedBox(height: 10),
            _buildInvestmentList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMarketSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('市场行情', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStockIndex('上证指数', '3124.56', '-0.45%'),
              _buildStockIndex('深证成指', '10123.45', '+1.23%'),
              _buildStockIndex('创业板指', '2045.12', '+0.88%'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStockIndex(String name, String value, String change) {
    bool isUp = change.contains('+');
    return Column(
      children: [
        Text(name, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isUp ? Colors.red : Colors.green)),
        Text(change, style: TextStyle(fontSize: 12, color: isUp ? Colors.red : Colors.green)),
      ],
    );
  }

  Widget _buildInvestmentList() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Row(
            children: [
              Text('为您推荐', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('稳健理财 · 某某货币基金'),
            subtitle: const Text('七日年化 2.45% | 低风险'),
            trailing: ElevatedButton(
              onPressed: () {},
              child: const Text('买入'),
            ),
          ),
        ],
      ),
    );
  }
}