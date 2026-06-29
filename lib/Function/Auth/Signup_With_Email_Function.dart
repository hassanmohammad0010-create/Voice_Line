import 'package:get/get.dart';
import 'package:hassontest/Function/Shared/Check_Internet_Function.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';

import 'package:hassontest/Service/Auth/Signup_Service.dart';
import 'package:hassontest/View/Auth/Email_Verify_Code_Page.dart';

signupWithEmailFunction({
  required String email,
  required String password,
}) async {
  if (await checkInternet()) {
    String? response = await SignupService().signinService(
      email: email,
      password: password,
    );
    if (response != null) {
      customSnackBar(title: 'Welcome', message: 'Please Enter Code');
      Get.to(EmailVerifyCodePage(email: email));
    }
  } else {
    customSnackBar(title: 'Warning', message: 'Please check your internet');
  }
}
