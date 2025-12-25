import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'models/home_menu_model.dart';

class MockData {
  static final List<HomeMenuModel> mainFunctions = [
    HomeMenuModel(title: '扫一扫', icon: FontAwesomeIcons.expand, color: Colors.white),
    HomeMenuModel(title: '收付款', icon: FontAwesomeIcons.moneyBillTransfer, color: Colors.white),
    HomeMenuModel(title: '出行', icon: FontAwesomeIcons.bus, color: Colors.white),
    HomeMenuModel(title: '卡包', icon: FontAwesomeIcons.wallet, color: Colors.white),
  ];

  static final List<HomeMenuModel> quickAccessMenu = [
    HomeMenuModel(title: '饿了么', icon: Icons.fastfood, color: Colors.blue),
    HomeMenuModel(title: '口碑', icon: Icons.restaurant, color: Colors.orange),
    HomeMenuModel(title: '充值中心', icon: Icons.phone_android, color: Colors.green),
    HomeMenuModel(title: '市民中心', icon: Icons.location_city, color: Colors.blueAccent),
    HomeMenuModel(title: '转账', icon: Icons.compare_arrows, color: Colors.redAccent),
    HomeMenuModel(title: '信用卡还款', icon: Icons.credit_card, color: Colors.indigo),
    HomeMenuModel(title: '芝麻信用', icon: FontAwesomeIcons.leaf, color: Colors.teal),
    HomeMenuModel(title: '火车票机票', icon: Icons.train, color: Colors.lightBlue),
    HomeMenuModel(title: '蚂蚁森林', icon: FontAwesomeIcons.tree, color: Colors.green),
    HomeMenuModel(title: '更多', icon: Icons.more_horiz, color: Colors.grey),
  ];

  static final List<MessageModel> messages = [
    MessageModel(
      title: '支付助手',
      subtitle: '你有一笔支付成功：向张三转账 100.00 元',
      time: '10:30',
      icon: Icons.notifications,
      iconColor: Colors.blue,
      isSystem: true,
    ),
    MessageModel(
      title: '服务提醒',
      subtitle: '你的快递已到达蜂巢快递柜，请凭码取件',
      time: '09:15',
      icon: Icons.mail_outline,
      iconColor: Colors.orange,
      isSystem: true,
    ),
    MessageModel(
      title: '李雷',
      subtitle: '下午一起去打球吗？',
      time: '昨天',
      icon: Icons.person,
      iconColor: Colors.grey,
    ),
    MessageModel(
      title: '蚂蚁财富',
      subtitle: '今日理财周报已生成，查看你的收益情况',
      time: '星期一',
      icon: Icons.trending_up,
      iconColor: Colors.redAccent,
      isSystem: true,
    ),
    MessageModel(
      title: '韩梅梅',
      subtitle: '[图片]',
      time: '12/23',
      icon: Icons.person,
      iconColor: Colors.grey,
    ),
  ];
}
