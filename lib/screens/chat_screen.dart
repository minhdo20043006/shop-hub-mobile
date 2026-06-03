import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chat hỗ trợ')),
      body: Center(
        child: Text('Chức năng chat đang được phát triển', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}