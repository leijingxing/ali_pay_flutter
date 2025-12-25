import 'package:flutter/material.dart';
import '../../../../mock_data.dart';
import 'widgets/message_item.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text('消息'),
        actions: [
          IconButton(icon: const Icon(Icons.contacts_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () {}),
        ],
      ),
      body: ListView.separated(
        itemCount: MockData.messages.length,
        separatorBuilder: (context, index) => const Divider(height: 1, indent: 70),
        itemBuilder: (context, index) {
          return MessageItem(message: MockData.messages[index]);
        },
      ),
    );
  }
}