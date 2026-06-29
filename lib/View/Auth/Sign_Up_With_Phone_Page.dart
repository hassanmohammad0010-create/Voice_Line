import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Function/Shared/Validation_Function.dart';
import 'package:hassontest/View/Auth/Email_Verify_Code_Page.dart';
import 'package:hassontest/View/Auth/Sign_In_Page.dart';
import 'package:hassontest/View/Auth/Sign_Up_with_Email_Page.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Text_Form_Faild.dart';

// ignore: must_be_immutable
class SignupWithPhonePage extends StatelessWidget {
  SignupWithPhonePage({super.key});
  final String pageName = '/SignupWithPhonePage';
  String? phone, password;
  GlobalKey<FormState> signupwithphoneKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constGrayColor,
      body: Form(
        key: signupwithphoneKey,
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
                maxLenght: 10,
                textInputType: TextInputType.numberWithOptions(),
                labelText: 'Phone',
                icon: Icon(Icons.phone, color: constColor, size: 28),
                onChange: (data) {
                  phone = data;
                },
                validator: (data) {
                  return Validation().numberValidation(data!);
                },
              ),
              CustomTextFormFaild(
                maxLine: 1,
                labelText: 'Password',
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
                title: 'Sign up ',
                onTap: () {
                  if (signupwithphoneKey.currentState!.validate()) {
                    Get.toNamed(EmailVerifyCodePage().pageName);
                  }
                },
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Do you already have an account?",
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
                      "Sign in",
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
                  Get.offNamed(SignupWithEmailPage().pageName);
                },
                child: Text(
                  "Sign up with email",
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
    );
  }
}
