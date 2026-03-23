import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Color _boxColor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Double Tap - Bùi Đại Nghĩa')),
      body: Center(
        child: GestureDetector(
          onDoubleTap: () {
            setState(() {
              _boxColor = _boxColor == Colors.blue ? Colors.red : Colors.blue;
            });
          },
          child: Container(width: 100, height: 100, color: _boxColor),
        ),
      ),
    );
  }
}