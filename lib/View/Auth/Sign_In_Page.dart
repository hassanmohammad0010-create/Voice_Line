import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Auth/Signin_Function.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';

import 'package:hassontest/View/Auth/Sign_Up_with_Email_Page.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

// ignore: must_be_immutable
class SigninPage extends StatelessWidget {
  SigninPage({super.key});
  final String pageName = '/SigninPage';
  String? email, password;
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  GlobalKey<FormState> signinKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constGrayColor,
      body: GetBuilder<LoadingIndcatorController>(
        builder: (controller) {
          return Form(
            key: signinKey,
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 48),
                      Image.asset(
                        'assets/Image/Auth_Image/signin.png',
                        height: 400,
                        width: 380,
                      ),
                      SizedBox(height: 32),
                      CustomTextFormFaild(
                        maxLine: 1,
                        labelText: 'Email'.tr,
                        icon: Icon(Icons.email, color: constColor, size: 28),
                        onChange: (data) {
                          email = data;
                        },
                        validator: (data) {
                          return Validation().emailValidate(data!);
                        },
                      ),
                      CustomTextFormFaild(
                        maxLine: 1,
                        labelText: 'Password'.tr,
                        icon: Icon(Icons.lock, color: constColor, size: 28),
                        onChange: (data) {
                          password = data;
                        },
                        validator: (data) {
                          return Validation().passwordValidator(data!);
                        },
                      ),
                      SizedBox(height: 32),
                      CustomButtom(
                        title: 'Sign in'.tr,
                        onTap: () async {
                          if (signinKey.currentState!.validate()) {
                            controller.isLoading();
                            await signinFunction(
                              email: email!,
                              password: password!,
                            );
                            controller.isntLoading();
                          }
                        },
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "You Don't have an account?".tr,
                            style: TextStyle(
                              color: constColor,
                              fontFamily: abhayaLibre,
                              fontSize: 24,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.offNamed(SignupWithEmailPage().pageName);
                            },
                            child: Text(
                              "Sign up".tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontFamily: abhayaLibre,
                                fontSize: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                CustomLoadingIndicator(load: controller.load),
              ],
            ),
          );
        },
      ),
    );
  }
}
