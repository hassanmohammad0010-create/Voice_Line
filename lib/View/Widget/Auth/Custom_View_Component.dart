import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomViewComponent extends StatelessWidget {
  String imagePath;
  String title;
  String text;
  CustomViewComponent({
    super.key,
    required this.imagePath,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: constGrayColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 100),
          Image.asset(imagePath, width: 420, height: 400),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 36,
                fontFamily: abhayaLibre,
                color: constColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontFamily: abhayaLibre, fontSize: 24),
            ),
          ),
        ],
      ),
    );
  }
}
