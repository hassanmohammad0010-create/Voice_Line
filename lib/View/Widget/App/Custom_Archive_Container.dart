import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Model/Complaint_Model.dart';
import 'package:hassontest/View/App/Complaint_Information_Display_Page.dart';

// ignore: must_be_immutable
class CustomArchiveContainer extends StatelessWidget {
  CustomArchiveContainer({
    super.key,
    required this.typeOfComplaint,
    required this.governmentalEntity,
    required this.numberOfComplint,
    required this.state,
    required this.complaintModel,
  });
  ComplaintModel complaintModel;
  String typeOfComplaint, governmentalEntity, state;
  int numberOfComplint;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.toNamed(
          ComplaintInformationDisplayPage().pageName,
          arguments: complaintModel,
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: SizedBox(
          height: 175,
          width: double.infinity,
          child: Card(
            child: Row(
              children: [
                Image.asset(
                  logoWithoutBackImage,
                  height: 170,
                  fit: BoxFit.contain,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        SizedBox(height: 16),
                        Text(
                          typeOfComplaint.tr,
                          style: TextStyle(
                            color: Color(0xff9F9E9F),
                            fontFamily: gabriela,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          governmentalEntity.tr,
                          softWrap: true,
                          style: TextStyle(
                            color: Color(0xff9F9E9F),
                            fontFamily: gabriela,
                            fontWeight: FontWeight.bold,

                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,

                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${numberOfComplint}',
                                style: TextStyle(
                                  color: Color(0xff9F9E9F),
                                  fontFamily: gabriela,
                                  fontSize: 20,
                                ),
                              ),
                              SizedBox(width: 16),
                              Container(
                                width: 110,
                                height: 40,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: constColor,
                                ),
                                child: Text(
                                  state.tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: gabriela,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
