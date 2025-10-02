import 'dart:ui';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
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
              children: [
                Align(alignment: Alignment(0.5, 0), child: BoxWidget()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BoxWidget extends StatelessWidget {
  const BoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // make the box responsive so it stays centered on narrow screens
    final screenWidth = MediaQuery.of(context).size.width;
    final boxWidth = math.min(600.0, screenWidth * 0.9);

    return IntrinsicHeight(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // Perspective
              ..rotateX(0) // Small rotation on the X-axis (up/down)
              ..rotateY(-0.35), // slightly less Y rotation to reduce left shift
            child: Stack(
              clipBehavior: Clip.none, // allow shadows to overflow
              children: [
                Center(
                  child: Container(
                    width: boxWidth,
                    height: 180,
                    decoration: BoxDecoration(
                      // shadow lives on the outer container so it won't be clipped
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(80),
                          spreadRadius: 0,
                          blurRadius: 20,
                          offset: Offset(5, 5),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15.0),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                        child: Container(
                          color: Color(0xFF3C3334).withAlpha(150),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 20),
            child: Column(
              children: [
                Text("A Test Text", style: TextStyle(color: Colors.white)),
                Text("A Test Text", style: TextStyle()),
                Text("A Test Text", style: TextStyle()),
              ],
            ),
          ),
          // render the burger after the frosted panel so it appears on top
          Align(
            alignment: Alignment(0.9, 0.1), // slightly above center
            child: Image.asset("assets/images/Burger_3D.png", height: 190),
          ),
        ],
      ),
    );
  }
}
