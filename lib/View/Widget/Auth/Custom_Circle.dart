import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomCircle extends StatelessWidget {
  Widget? columnChild;
  Color color;
  double width, height;
  CustomCircle({
    super.key,
    this.columnChild,
    required this.height,
    required this.width,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 300,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 15,
              spreadRadius: 2,
              offset: Offset(-10, -8), // Left-up direction shadow
            ),
          ],
        ),
        alignment: Alignment.center,
        child: columnChild ?? Text(''),
      ),
    );
  }
}
