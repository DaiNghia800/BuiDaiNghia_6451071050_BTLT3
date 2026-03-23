import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tap Demo - Bùi Đại Nghĩa')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('You tapped the box!')),
            );
          },
          child: Container(width: 100, height: 100, color: Colors.blue),
        ),
      ),
    );
  }
}