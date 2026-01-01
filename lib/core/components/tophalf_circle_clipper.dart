import 'package:flutter/material.dart';

class TopHalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    double arcHeight = size.height * 0.3; // Lower value = arc moves higher

    // Start from bottom left
    path.moveTo(0, size.height);

    // Go up to arc start
    path.lineTo(0, arcHeight);

    // Top arc
    path.arcToPoint(
      Offset(size.width, arcHeight),
      radius: Radius.circular(size.width),
      clockwise: true,
    );

    // Go down to bottom right
    path.lineTo(size.width, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
