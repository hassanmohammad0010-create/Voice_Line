import 'package:get/get.dart';

class SignupController extends GetxController {
  bool emailVisible = true;
  bool passwordVisible = false;

  onTap() {
    emailVisible = !emailVisible;
    passwordVisible = !passwordVisible;
  }
}
