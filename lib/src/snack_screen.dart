import 'package:flutter/material.dart';
import 'package:widgets_jp/src/box_widget.dart';

class SnackScreen extends StatelessWidget {
  const SnackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/bg_mainscreen.png",
              fit: BoxFit.cover,
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [Align(alignment: Alignment(0.5, 0), child: BoxWidget())],
          ),
        ],
      ),
    );
  }
}
