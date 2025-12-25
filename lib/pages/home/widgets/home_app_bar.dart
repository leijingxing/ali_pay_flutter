import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../mock_data.dart';
import '../../../../models/home_menu_model.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: true,
      snap: true,
      expandedHeight: 140.0, // Expanded height for the blue area
      backgroundColor: AppTheme.primaryColor,
      title: Row(
        children: [
          const Text('杭州', style: TextStyle(fontSize: 16)),
          const Icon(Icons.keyboard_arrow_down, size: 16),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2), // Semi-transparent white
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                children: [
                  SizedBox(width: 10),
                  Icon(Icons.search, color: Colors.white, size: 20),
                  SizedBox(width: 8),
                  Text('搜索服务', style: TextStyle(color: Colors.white, fontSize: 14)),
                  Spacer(),
                  Icon(Icons.mic_none, color: Colors.white, size: 20),
                  SizedBox(width: 10),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.add_circle_outline),
        ],
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          color: AppTheme.primaryColor,
          padding: const EdgeInsets.only(top: 80, bottom: 10), // Adjust based on SafeArea
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: MockData.mainFunctions.map((menu) => _buildTopIcon(menu)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildTopIcon(HomeMenuModel menu) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(menu.icon, color: Colors.white, size: 28),
        const SizedBox(height: 4),
        Text(
          menu.title,
          style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
