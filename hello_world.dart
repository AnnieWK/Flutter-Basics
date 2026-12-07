import 'package:flutter/material.dart';

/// Exercise: the smallest possible screen (from lesson4).
class HelloWorldPage extends StatelessWidget {
  const HelloWorldPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Hello World!')),
    );
  }
}
