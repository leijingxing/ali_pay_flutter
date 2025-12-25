import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import 'widgets/mine_header.dart';
import 'widgets/asset_overview.dart';
import 'widgets/menu_item.dart';

class MinePage extends StatelessWidget {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none, // Allow overflow for the asset card if needed
              children: [
                // Background block to extend the blue color slightly behind the card
                Container(
                  height: 200, // Approximate height of header + half card
                  color: AppTheme.primaryColor,
                ),
                const Column(
                  children: [
                    MineHeader(),
                    AssetOverview(),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Menu List
            const Column(
              children: [
                MenuItem(
                  icon: FontAwesomeIcons.fileInvoiceDollar,
                  title: '账单',
                  iconColor: Colors.orange,
                ),
                Divider(height: 1, indent: 60),
                MenuItem(
                  icon: FontAwesomeIcons.chartPie,
                  title: '总资产',
                  subtitle: '账户资金安全保障中',
                  iconColor: Colors.blue,
                ),
                Divider(height: 1, indent: 60),
                MenuItem(
                  icon: FontAwesomeIcons.piggyBank,
                  title: '余额宝',
                  iconColor: Colors.redAccent,
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Column(
              children: [
                MenuItem(
                  icon: FontAwesomeIcons.leaf,
                  title: '芝麻信用',
                  iconColor: Colors.teal,
                ),
                Divider(height: 1, indent: 60),
                MenuItem(
                  icon: FontAwesomeIcons.handHoldingHeart,
                  title: '蚂蚁公益',
                  iconColor: Colors.pinkAccent,
                ),
              ],
            ),
            const SizedBox(height: 12),
             const Column(
              children: [
                MenuItem(
                  icon: Icons.settings,
                  title: '设置',
                  iconColor: Colors.grey,
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}