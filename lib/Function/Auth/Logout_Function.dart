import 'package:get/get.dart';
import 'package:hassontest/Function/Shared/Check_Internet_Function.dart';
import 'package:hassontest/Function/Shared/Snack_Bar_Function.dart';
import 'package:hassontest/Service/Auth/Logout_Service.dart';
import 'package:hassontest/View/Auth/Reception_Page.dart';

logoutFunction() async {
  if (await checkInternet()) {
    String? res = await LogoutService().logout();
    if (res != null) {
      Get.offAllNamed(ReceptionPage().pageName);
    }
  } else {
    customSnackBar(title: 'Warning', message: 'Please check your internet');
  }
}
