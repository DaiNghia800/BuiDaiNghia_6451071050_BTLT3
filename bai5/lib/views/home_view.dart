import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  double _x = 0.0;
  double _y = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pointer Events - Bùi Đại Nghĩa')),
      body: Center(
        child: Listener(
          onPointerDown: (PointerDownEvent event) {
            setState(() {
              _x = event.localPosition.dx;
              _y = event.localPosition.dy;
            });
          },
          child: Container(
            width: 300,
            height: 300,
            color: Colors.grey[300],
            alignment: Alignment.center,
            child: Text('X: ${_x.toStringAsFixed(2)}, Y: ${_y.toStringAsFixed(2)}'),
          ),
        ),
      ),
    );
  }
}