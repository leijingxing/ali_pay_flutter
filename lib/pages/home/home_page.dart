import 'package:flutter/material.dart';
import 'widgets/home_app_bar.dart';
import 'widgets/quick_access_menu.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: CustomScrollView(
        slivers: [
          const HomeAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                const QuickAccessMenu(),
                const SizedBox(height: 10),
                _buildNotificationBar(),
                const SizedBox(height: 10),
                _buildMockContent(), // Content to make the page scrollable
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationBar() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.notifications_none, color: Colors.blue, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '蚂蚁财富：今日基金收益已更新，快来看看吧！',
              style: TextStyle(color: Colors.grey[800], fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildMockContent() {
    return Column(
      children: List.generate(10, (index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text('推荐内容卡片 $index')),
        );
      }),
    );
  }
}