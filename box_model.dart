import 'package:flutter/material.dart';

/// Exercise: Container with margin, padding, colour and size (from my_first_app).
class BoxModelPage extends StatelessWidget {
  const BoxModelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My First App')),
      body: Container(
        margin: const EdgeInsets.all(100),
        padding: const EdgeInsets.all(100),
        color: Colors.red,
        height: 100,
        width: 100,
        child: const Text('Hello, World!'),
      ),
    );
  }
}
