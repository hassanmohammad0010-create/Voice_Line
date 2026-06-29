import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomRow extends StatelessWidget {
  CustomRow({super.key, required this.data, required this.title});
  String data;
  String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Color(0xff9F9E9F),
            fontFamily: gabriela,
            fontSize: 20,
          ),
        ),
        Text(
          '${data.substring(0, 10)} / ${data.substring(11, 16)}',
          style: TextStyle(
            color: Color(0xff9F9E9F),
            fontFamily: gabriela,
            fontSize: 20,
          ),
        ),
      ],
    );
  }
}
