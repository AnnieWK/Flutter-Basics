import 'package:flutter/material.dart';

/// Mini challenge (from task2): Container + padding + margin + network image
/// + ElevatedButton.icon + Column + FloatingActionButton.
class MiniChallengePage extends StatelessWidget {
  const MiniChallengePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('my first app'),
        centerTitle: true,
        backgroundColor: Colors.red[600],
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
        padding: const EdgeInsets.all(25.0),
        color: Colors.amber,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Network image so it runs with zero setup.
            Image.network(
              'https://images.unsplash.com/photo-1462331940025-496dfbfc7564',
              height: 200.0,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image_not_supported, size: 64),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton.icon(
              onPressed: () => debugPrint('button pressed!'),
              icon: const Icon(Icons.mail),
              label: const Text('mail me'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.red[600],
        child: const Icon(Icons.add),
      ),
    );
  }
}
