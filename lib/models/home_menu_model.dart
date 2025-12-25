import 'package:flutter/material.dart';

class HomeMenuModel {
  final String title;
  final IconData icon;
  final Color color;

  HomeMenuModel({
    required this.title,
    required this.icon,
    required this.color,
  });
}

class MessageModel {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;
  final bool isSystem;

  MessageModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
    this.isSystem = false,
  });
}
