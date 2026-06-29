import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Auth/Signup_With_Email_Function.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';

import 'package:hassontest/View/Auth/Sign_In_Page.dart';
import 'package:hassontest/View/Auth/Sign_Up_With_Phone_Page.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

// ignore: must_be_immutable
class SignupWithEmailPage extends StatelessWidget {
  SignupWithEmailPage({super.key});
  final String pageName = '/SignupWithEmailPage';
  String? email, password;
  GlobalKey<FormState> signupWithEmailKey = GlobalKey();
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
              Form(
                key: signupWithEmailKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 48),
                      Image.asset(
                        'assets/Image/Auth_Image/Sign up-amico.png',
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
                        title: 'Sign up'.tr,
                        onTap: () async {
                          if (signupWithEmailKey.currentState!.validate()) {
                            controller.isLoading();
                            await signupWithEmailFunction(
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
                            "Do you already have an account?".tr,
                            style: TextStyle(
                              color: constColor,
                              fontFamily: gabriela,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.offNamed(SigninPage().pageName);
                            },
                            child: Text(
                              "Sign in".tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontFamily: gabriela,
                                fontSize: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.offNamed(SignupWithPhonePage().pageName);
                        },
                        child: Text(
                          "Sign up with phone number".tr,
                          style: TextStyle(
                            color: constColor,
                            fontFamily: gabriela,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              CustomLoadingIndicator(load: controller.load),
            ],
          );
        },
      ),
    );
  }
}
