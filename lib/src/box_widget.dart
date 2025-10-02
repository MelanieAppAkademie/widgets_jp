import 'dart:ui';

import 'package:flutter/material.dart';

class BoxWidget extends StatelessWidget {
  const BoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        PerspectiveBox(),
        Padding(
          padding: EdgeInsetsGeometry.all(20),
          child: Column(
            children: [
              Text(
                "Text 1",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              Text(
                "Text 1",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
              Text(
                "Text 1",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment(1, 1),
          child: Image.asset("assets/images/Burger_3D.png", height: 200),
        ),
      ],
    );
  }
}

class PerspectiveBox extends StatelessWidget {
  const PerspectiveBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform(
      alignment: Alignment.center,
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateX(0)
        ..rotateY(-0.45),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 400,
              height: 200,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black38,
                    spreadRadius: 0,
                    blurRadius: 20,
                    offset: Offset(5, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 200,
                    width: 400,
                    decoration: BoxDecoration(
                      border: BoxBorder.all(color: Color(0xFFFFFFFF)),
                      color: Color(0xFF3C3334).withAlpha(100),
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
