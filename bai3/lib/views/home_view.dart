import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Long Press - Bùi Đại Nghĩa')),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Long press detected')),
            );
          },
          child: const Card(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text('Press and hold me'),
            ),
          ),
        ),
      ),
    );
  }
}