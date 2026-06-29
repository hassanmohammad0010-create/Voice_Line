import 'package:get/get.dart';
import 'package:hassontest/Function/Shared/Check_Internet_Function.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/Service/Auth/Signin_Service.dart';
import 'package:hassontest/View/App/Main_App_Page.dart';

signinFunction({required String email, required String password}) async {
  if (await checkInternet()) {
    String? response = await SigninService().signinService(
      email: email,
      password: password,
    );
    if (response != null) {
      Get.offAllNamed(MainAppPage().pageName);
    }
  } else {
    customSnackBar(title: 'Warning', message: 'Please check your internet');
  }
}
