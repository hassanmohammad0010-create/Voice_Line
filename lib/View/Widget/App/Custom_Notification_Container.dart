import 'package:flutter/material.dart';
import 'package:hassontest/Const/const.dart';

// ignore: must_be_immutable
class CustomNotificationContainer extends StatelessWidget {
  CustomNotificationContainer({
    super.key,
    required this.complaintNumber,
    required this.stageName,
  });
  String complaintNumber, stageName;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: SizedBox(
        // height: 140,
        width: double.infinity,
        child: Card(
          child: Row(
            children: [
              Image.asset(logoWithoutBackImage, height: 130),
              Flexible(
                child: Text(
                  textAlign: TextAlign.left,
                  'Complaint number $complaintNumber has entered the $stageName stage',
                  softWrap: true,

                  style: TextStyle(
                    color: Color(0xff9F9E9F),
                    fontFamily: gabriela,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
