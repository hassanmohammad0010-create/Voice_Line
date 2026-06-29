import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/App/Get_My_Archive_Controller.dart';
import 'package:hassontest/Controller/App/Pick_Files_Controller.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';
import 'package:hassontest/Service/App/Submit_Service.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Drop_Down.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

showModelBottomSheet(context) {
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  // ignore: unused_local_variable
  PickFilesController pickFilesController = Get.put(PickFilesController());
  GetMyArchiveController getMyArchiveController = Get.find();
  String? typeOfComplaint, governmentalEntity, location, descripe;
  GlobalKey<FormState> mainPageKey = GlobalKey();
  showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
    ),
    isScrollControlled: true,
    context: context,
    builder: (context) {
      return GetBuilder<LoadingIndcatorController>(
        builder: (controller) {
          return GetBuilder<PickFilesController>(
            builder: (pickFilesController) {
              // pickFilesController.clearFile();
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
                          Row(
                            children: [
                              SizedBox(width: 8),
                              GestureDetector(
                                onTap: () async {
                                  await pickFilesController.pickFiles();
                                },
                                child: Container(
                                  height: 70,
                                  alignment: Alignment.center,
                                  width: 70,
                                  decoration: BoxDecoration(
                                    color: constColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(Icons.add, color: Colors.white),
                                ),
                              ),
                              SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  pickFilesController.clearFile();
                                },
                                child: Container(
                                  height: 70,
                                  alignment: Alignment.center,
                                  width: 70,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (pickFilesController
                              .selectedAttachments
                              .isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 12.0),
                              child: Text(
                                'Selected attachments: ${pickFilesController.selectedAttachments.length} ',
                                style: TextStyle(color: constColor),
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
                          Align(
                            alignment: AlignmentGeometry.center,
                            child: CustomButtom(
                              title: 'Agree',
                              onTap: () async {
                                if (mainPageKey.currentState!.validate()) {
                                  loadingIndcatorController.isLoading();
                                  print(
                                    pickFilesController.selectedAttachments,
                                  );
                                  await SubmitService().submitComplaint(
                                    selectedAttachments:
                                        pickFilesController.selectedAttachments,
                                    complaintType: typeOfComplaint!,
                                    authority: governmentalEntity!,
                                    location: location!,
                                    description: descripe!,
                                  );
                                  await getMyArchiveController.upDate();

                                  loadingIndcatorController.isntLoading();
                                }
                              },
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                  // CustomLoadingIndicator(load: controller.load),
                ],
              );
            },
          );
        },
      );
    },
  );
}
