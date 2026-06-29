import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';

class CustomBackContainer extends StatelessWidget {
  const CustomBackContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 32),
      child: GestureDetector(
        onTap: () {
          Get.back();
        },
        child: Container(
          decoration: BoxDecoration(
            color: constGrayColor,
            borderRadius: BorderRadius.circular(8),
          ),
          height: 70,
          width: 70,
          child: Icon(Icons.arrow_back, size: 40),
        ),
      ),
    );
  }
}
