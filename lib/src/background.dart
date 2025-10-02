import 'dart:ui';
import 'dart:math' as math;

import 'package:flutter/material.dart';

// Definieren Sie hier Ihre CustomPainter-Klasse
class WavePainter extends CustomPainter {
  final Color topColor;
  final Color bottomColor;

  WavePainter({required this.topColor, required this.bottomColor});

  @override
  void paint(Canvas canvas, Size size) {
    // Farben für den Farbverlauf (angepasst an Ihr Design)
    const topWaveColor = Color(0xFF6A1B9A); // Dunkleres Lila
    const bottomWaveColor = Color(0xFFC2185B); // Dunkles Pink

    // Die Welle soll den gesamten Hintergrund füllen
    // Wir lassen sie etwas außerhalb des sichtbaren Bereichs beginnen,
    // damit die Kurve sanfter ist.

    final paint = Paint()
      ..shader = LinearGradient(
        colors: [topWaveColor, bottomWaveColor],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();

    // 1. Startpunkt: Links oben (außerhalb des Bildschirms)
    path.moveTo(0, 20);

    // **********************************************
    // WELLEN-FORM DEFINIEREN MIT QUADRATIC BEZIER CURVES
    // Die y-Werte sind in diesem Fall hoch, da wir die Welle nur oben
    // als Trennlinie haben wollen.
    // **********************************************

    // Erste Kurve: Aufwärts
    // Startet bei (0, 0).
    // Endpunkt: Mitte oben
    final firstControlPoint = Offset(
      size.width * 0.2,
      size.height * 0.1,
    ); // Steuerpunkt zieht nach oben
    final firstEndPoint = Offset(size.width * 0.4, size.height * 0.05);

    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    // Zweite Kurve: Abwärts
    // Endpunkt: Rechts oben
    final secondControlPoint = Offset(
      size.width * 0.7,
      size.height * -0.05,
    ); // Steuerpunkt zieht nach unten
    final secondEndPoint = Offset(size.width, size.height * 0.1);

    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    // **********************************************

    // 2. Linie zum rechten unteren Eck
    path.lineTo(size.width, size.height);
    // 3. Linie zum linken unteren Eck
    path.lineTo(0, size.height);
    // 4. Pfad schließen
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // Normalerweise true, wenn Parameter übergeben werden, die sich ändern können
    return false;
  }
}

// -------------------------------------------------------------------
