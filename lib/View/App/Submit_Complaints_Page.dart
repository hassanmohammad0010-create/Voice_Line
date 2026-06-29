import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/App/Pick_Files_Controller.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';

import 'package:hassontest/Service/App/Submit_Service.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Drop_Down.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

// ignore: must_be_immutable
class SubmitComplaintsPage extends StatelessWidget {
  SubmitComplaintsPage({super.key});
  final String pageName = '/HomePage';
  String? typeOfComplaint, governmentalEntity, location, descripe;
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  PickFilesController pickFilesController = Get.put(PickFilesController());
  GlobalKey<FormState> mainPageKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constGrayColor,
      body: GetBuilder<LoadingIndcatorController>(
        builder: (controller) {
          return GetBuilder<PickFilesController>(
            builder: (pickFilesController) {
              return Stack(
                children: [
                  SingleChildScrollView(
                    child: Form(
                      key: mainPageKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16),
                          CustomDropDown(
                            itemList: typeOfComplaintList,
                            hintText: 'Type of complaint',
                            icon: Icon(Icons.content_paste_search_sharp),
                            onChanched: (data) {
                              typeOfComplaint = data;
                            },
                          ),
                          CustomDropDown(
                            itemList: governmentalEntityList,
                            hintText: 'Governmental entity',
                            icon: Icon(Icons.business_outlined),
                            onChanched: (data) {
                              governmentalEntity = data;
                            },
                          ),
                          CustomDropDown(
                            itemList: locationList,
                            hintText: 'Location',
                            icon: Icon(Icons.location_on_sharp),
                            onChanched: (data) {
                              location = data;
                            },
                          ),
                          CustomTextFormFaild(
                            labelText: 'Description of the problem',
                            onChange: (data) {
                              descripe = data;
                            },
                            icon: Icon(Icons.paste),
                            validator: (data) {
                              return Validation().generalValidation(data!);
                            },
                            maxLine: 10,
                          ),
                          const Divider(
                            color: constColor,
                            thickness: 1,
                            endIndent: 16,
                            indent: 16,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Text(
                              'Files',
                              style: TextStyle(
                                color: constColor,
                                fontFamily: gabriela,
                                fontWeight: FontWeight.bold,
                                fontSize: 32,
                              ),
                            ),
                          ),
                          //         if (_selectedAttachments.isNotEmpty)
                          // Padding(
                          //   padding: const EdgeInsets.only(top: 12.0),
                          //   child: Text(
                          //     'Selected attachments: ${_selectedAttachments.length} ',
                          //     style: TextStyle(color: Colors.green),
                          //   ),
                          // ),
                          GestureDetector(
                            child: Container(
                              color: constColor,
                              width: 50,
                              height: 58,
                              child: Icon(Icons.import_contacts),
                            ),
                          ),

                          SizedBox(height: 8),
                          const Divider(
                            color: constColor,
                            thickness: 1,
                            endIndent: 16,
                            indent: 16,
                          ),
                          SizedBox(height: 16),
                          CustomButtom(
                            title: 'Agree',
                            onTap: () async {
                              if (mainPageKey.currentState!.validate()) {
                                loadingIndcatorController.isLoading();
                                // await SubmitComplaintService()
                                //     .submitComplaintService(
                                //       complaintType: typeOfComplaint!,
                                //       authority: governmentalEntity!,
                                //       location: location!,
                                //       description: descripe!,
                                //     );?
                                await SubmitService().submitComplaint(
                                  selectedAttachments:
                                      pickFilesController.selectedAttachments,
                                  complaintType: typeOfComplaint!,
                                  authority: governmentalEntity!,
                                  location: location!,
                                  description: descripe!,
                                );
                                loadingIndcatorController.isntLoading();
                              }
                            },
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                  CustomLoadingIndicator(load: controller.load),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
