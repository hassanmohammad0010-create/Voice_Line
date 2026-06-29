import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Auth/Verify_Function.dart';

import 'package:hassontest/View/Widget/Auth/Custom_OTB.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';

// ignore: must_be_immutable
class EmailVerifyCodePage extends StatelessWidget {
  EmailVerifyCodePage({super.key, this.email});
  final String pageName = '/EmailVerifyCodePage';
  String? email;
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constGrayColor,
      body: GetBuilder<LoadingIndcatorController>(
        builder: (controller) {
          return Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 64),
                  Image.asset('assets/Image/Auth_Image/Email_Verify_Code.png'),
                  SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Verify Account'.tr,
                      style: TextStyle(
                        fontSize: 36,
                        color: constColor,
                        fontFamily: abhayaLibre,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Please check your email/phone number we sent a verify code'
                          .tr,
                      style: TextStyle(
                        fontSize: 18,
                        color: constColor,
                        fontFamily: gabriela,
                      ),
                    ),
                  ),
                  SizedBox(height: 96),
                  CustomOtb(
                    onSubmit: (data) async {
                      controller.isLoading();
                      await verifyFuction(email: email!, otb: data);
                      controller.isntLoading();
                    },
                  ),
                ],
              ),
              CustomLoadingIndicator(load: controller.load),
            ],
          );
        },
      ),
    );
  }
}
