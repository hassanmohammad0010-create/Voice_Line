import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Function/App/Edit_Information_BottomSheet.dart';

import 'package:hassontest/Model/Complaint_Model.dart';
import 'package:hassontest/View/Widget/App/Custom_Back_Container.dart';
import 'package:hassontest/View/Widget/App/Custom_Container.dart';
import 'package:hassontest/View/Widget/App/Custom_Row.dart';

// ignore: must_be_immutable
class ComplaintInformationDisplayPage extends StatelessWidget {
  ComplaintInformationDisplayPage({super.key});
  final String pageName = '/ComplaintInformationDisplayPage';

  @override
  Widget build(BuildContext context) {
    final ComplaintModel complaintModel = Get.arguments as ComplaintModel;

    return Scaffold(
      floatingActionButton:
          // complaintModel.status == 'refuse'
          //     ?
          FloatingActionButton(
            onPressed: () {
              editInformationBottomSheet(
                context,
                complaintModel: complaintModel,
              );
            },
            backgroundColor: constColor,
            child: Icon(Icons.edit, color: Colors.white),
          ),
      // : null,
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              alignment: Alignment.topLeft,
              color: constColor,
              height: 150,
              width: double.infinity,
              child: CustomBackContainer(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 16),
                  Text(
                    complaintModel.typeOfComplaint.tr,
                    style: TextStyle(
                      color: constColor,
                      fontFamily: abhayaLibre,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    complaintModel.authority.tr,
                    style: TextStyle(
                      color: constColor,
                      fontFamily: abhayaLibre,
                      fontWeight: FontWeight.bold,

                      fontSize: 32,
                    ),
                  ),
                  SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "${complaintModel.id}",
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
                            complaintModel.status.tr,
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
                  SizedBox(height: 8),
                  CustomRow(
                    data: complaintModel.created,
                    title: 'Created At : '.tr,
                  ),
                  CustomRow(
                    data: complaintModel.updated,
                    title: 'Updated At : '.tr,
                  ),
                  SizedBox(height: 8),
                  const Divider(
                    color: constColor,
                    thickness: 1,
                    endIndent: 16,
                    indent: 16,
                  ),
                  Text(
                    'Description of the problem'.tr,
                    style: TextStyle(
                      color: constColor,
                      fontFamily: abhayaLibre,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      complaintModel.description,
                      style: TextStyle(
                        color: Color(0xff9F9E9F),
                        fontFamily: gabriela,

                        fontSize: 22,
                      ),
                    ),
                  ),
                  const Divider(
                    color: constColor,
                    thickness: 1,
                    endIndent: 16,
                    indent: 16,
                  ),
                  Text(
                    'Files'.tr,
                    style: TextStyle(
                      color: constColor,
                      fontFamily: abhayaLibre,
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                    ),
                  ),
                  complaintModel.attechments! == ""
                      ? Text(
                          "There aren't no files to display ".tr,
                          style: TextStyle(
                            fontFamily: pacifico,
                            fontSize: 22,
                            color: Color(0xff9F9E9F),
                          ),
                        )
                      : GestureDetector(
                          onTap: () {
                            Get.bottomSheet(
                              enableDrag: true,
                              Container(
                                width: double.infinity,
                                color: constColor,
                                child: Image.network(
                                  'http://10.0.2.2:8000/${complaintModel.attechments}',
                                ),
                              ),
                            );
                          },
                          child: CustomContainer(
                            child: Image.network(
                              'http://10.0.2.2:8000/${complaintModel.attechments}',
                            ),
                          ),
                        ),
                  const Divider(
                    color: constColor,
                    thickness: 1,
                    endIndent: 16,
                    indent: 16,
                  ),

                  SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
