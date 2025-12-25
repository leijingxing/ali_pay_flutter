import 'package:flutter/material.dart';

class FinanceHeader extends StatefulWidget {
  const FinanceHeader({super.key});

  @override
  State<FinanceHeader> createState() => _FinanceHeaderState();
}

class _FinanceHeaderState extends State<FinanceHeader> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('总资产 (元)', style: TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(width: 8),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  _isVisible ? Icons.visibility : Icons.visibility_off,
                  size: 18,
                  color: Colors.grey,
                ),
                onPressed: () => setState(() => _isVisible = !_isVisible),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _isVisible ? '128,456.78' : '****',
            style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          const Row(
            children: [
              Text('昨日收益 ', style: TextStyle(color: Colors.grey, fontSize: 12)),
              Text('+12.45', style: TextStyle(color: Colors.red, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
