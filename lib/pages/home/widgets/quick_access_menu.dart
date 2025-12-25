import 'package:flutter/material.dart';
import '../../../../mock_data.dart';
import '../../../../models/home_menu_model.dart';

class QuickAccessMenu extends StatelessWidget {
  const QuickAccessMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 16,
          crossAxisSpacing: 8,
          childAspectRatio: 0.85,
        ),
        itemCount: MockData.quickAccessMenu.length,
        itemBuilder: (context, index) {
          return _buildMenuItem(MockData.quickAccessMenu[index]);
        },
      ),
    );
  }

  Widget _buildMenuItem(HomeMenuModel menu) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(menu.icon, size: 28, color: menu.color),
        const SizedBox(height: 8),
        Text(
          menu.title,
          style: const TextStyle(fontSize: 12, color: Colors.black87),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
