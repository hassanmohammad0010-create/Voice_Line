import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/App/Get_My_Archive_Controller.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';
import 'package:hassontest/Model/Complaint_Model.dart';
import 'package:hassontest/Service/App/UP_Date_Complaints_Service.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

editInformationBottomSheet(context, {required ComplaintModel complaintModel}) {
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  String? description;
  GlobalKey<FormState> editButtomSheet = GlobalKey();
  showModalBottomSheet(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
    ),
    // isScrollControlled: true,
    context: context,
    builder: (context) {
      return GetBuilder<LoadingIndcatorController>(
        builder: (controller) {
          return Form(
            key: editButtomSheet,
            child: Stack(
              children: [
                Column(
                  children: [
                    SizedBox(height: 16),
                    Text(
                      'Please Tell us more information'.tr,
                      style: TextStyle(
                        color: constColor,
                        fontFamily: abhayaLibre,
                        fontSize: 28,
                      ),
                    ),
                    SizedBox(height: 16),

                    CustomTextFormFaild(
                      initialValue: complaintModel.description,
                      labelText: 'Description of the problem',
                      onChange: (data) {
                        description = data;
                      },
                      icon: Icon(Icons.paste),
                      validator: (data) {
                        return Validation().generalValidation(data!);
                      },
                      maxLine: 10,
                    ),
                    SizedBox(height: 16),

                    CustomButtom(
                      title: 'Agree',
                      onTap: () async {
                        if (editButtomSheet.currentState!.validate()) {
                          loadingIndcatorController.isLoading();
                          await UPDateComplaintService().upDateComplaint(
                            description: description!,
                            id: complaintModel.id,
                          );
                          GetMyArchiveController getMyArchiveController =
                              Get.find();
                          await getMyArchiveController.upDate();
                          loadingIndcatorController.isntLoading();
                        }
                      },
                    ),
                    SizedBox(height: 16),
                  ],
                ),
                CustomLoadingIndicator(load: loadingIndcatorController.load),
              ],
            ),
          );
        },
      );
    },
  );
}
