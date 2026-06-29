import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/View/Auth/Sign_In_Page.dart';
import 'package:hassontest/View/Auth/Sign_Up_with_Email_Page.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Auth/Custom_Circle.dart';

class ReceptionPage extends StatelessWidget {
  const ReceptionPage({super.key});
  final String pageName = '/ReceptionPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constColor,
      body: Stack(
        children: [
          Align(
            alignment: AlignmentGeometry.topCenter,
            child: Image.asset(logoWithoutBackImage),
          ),
          Positioned(
            bottom: -120,
            right: -50,

            child: CustomCircle(
              height: 600,
              width: 600,
              color: constWhiteColor,
            ),
          ),
          Positioned(
            bottom: -190,
            right: -50,

            child: CustomCircle(
              height: 600,
              width: 600,
              color: constGrayColor,
              columnChild: Padding(
                padding: const EdgeInsets.only(left: 100, top: 100),
                child: Column(
                  children: [
                    Text(
                      'Choose one option'.tr,
                      style: TextStyle(
                        color: constColor,
                        fontFamily: gabriela,
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Select sign in or sign up'.tr,
                      style: TextStyle(
                        color: constColor,
                        fontFamily: abhayaLibre,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 16),
                    CustomButtom(
                      title: 'Sign in'.tr,
                      onTap: () {
                        Get.toNamed(SigninPage().pageName);
                      },
                    ),
                    CustomButtom(
                      title: 'Sign up'.tr,
                      onTap: () {
                        Get.toNamed(SignupWithEmailPage().pageName);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
