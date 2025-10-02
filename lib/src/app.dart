import 'dart:ui';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:widgets_jp/src/snack_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SnackScreen());
  }
}
