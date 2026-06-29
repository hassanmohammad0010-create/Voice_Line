import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomButtom extends StatelessWidget {
  CustomButtom({super.key, required this.title, required this.onTap});
  String title;
  VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: AlignmentGeometry.center,
          width: 350,
          height: 50,
          decoration: BoxDecoration(
            color: constColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontFamily: gabriela,
              fontSize: 24,
            ),
          ),
        ),
      ),
    );
  }
}
