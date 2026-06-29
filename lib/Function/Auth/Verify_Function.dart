import 'package:get/get.dart';
import 'package:hassontest/Function/Shared/Check_Internet_Function.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/Service/Auth/Email_Verify_Service.dart';
import 'package:hassontest/View/Auth/On_Bording/Custom_Page_View.dart';

verifyFuction({required String email, required String otb}) async {
  if (await checkInternet()) {
    String? response = await EmailVerifyService().emailVerifyService(
      email: email,
      otbCode: otb,
    );
    if (response != null) {
      Get.offAllNamed(CustomPageView().pageName);
    }
  } else {
    customSnackBar(title: 'Warning', message: 'Please check your internet');
  }
}
