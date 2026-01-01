import 'package:flutter/material.dart';

class BottomHalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    final double arcHeight = size.height * 0.3; // adjust depth

    // Start from top-left
    path.moveTo(0, 0);

    // Go to bottom-left curve start
    path.lineTo(0, size.height - arcHeight);

    // Bottom arc (curve outward)
    path.arcToPoint(
      Offset(size.width, size.height - arcHeight),
      radius: Radius.circular(size.width),
      clockwise: false,
    );

    // Go up to top-right
    path.lineTo(size.width, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
