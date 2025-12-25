import 'package:flutter/material.dart';
import '../../../../models/home_menu_model.dart';

class MessageItem extends StatelessWidget {
  final MessageModel message;

  const MessageItem({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: message.isSystem ? message.iconColor.withOpacity(0.1) : Colors.grey[200],
          child: Icon(message.icon, color: message.iconColor, size: 24),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(message.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
            Text(message.time, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        subtitle: Text(
          message.subtitle,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),
    );
  }
}
