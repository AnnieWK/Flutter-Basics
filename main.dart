import 'package:flutter/material.dart';

import 'exercises/box_model.dart';
import 'exercises/hello_it_students.dart';
import 'exercises/hello_world.dart';
import 'exercises/icon_page.dart';
import 'exercises/mini_challenge.dart';

void main() => runApp(const FlutterBasicsApp());

class FlutterBasicsApp extends StatelessWidget {
  const FlutterBasicsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Basics',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.red),
      home: const MenuPage(),
    );
  }
}

class _Exercise {
  final String title;
  final String subtitle;
  final Widget Function() page;
  const _Exercise(this.title, this.subtitle, this.page);
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  static final _exercises = <_Exercise>[
    _Exercise('Hello World', 'The smallest possible screen',
        () => const HelloWorldPage()),
    _Exercise('Hello, IT Students', 'AppBar and styled, centred text',
        () => const HelloItStudentsPage()),
    _Exercise('Box model', 'Container with margin, padding and colour',
        () => const BoxModelPage()),
    _Exercise('Icon page', 'A single centred Icon', () => const IconPage()),
    _Exercise('Mini challenge', 'Image, button, Column and FAB together',
        () => const MiniChallengePage()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Basics'), centerTitle: true),
      body: ListView.separated(
        itemCount: _exercises.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final e = _exercises[i];
          return ListTile(
            leading: CircleAvatar(child: Text('${i + 1}')),
            title: Text(e.title),
            subtitle: Text(e.subtitle),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => e.page()),
            ),
          );
        },
      ),
    );
  }
}
