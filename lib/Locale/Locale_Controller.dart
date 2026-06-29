import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:hassontest/main.dart';

class MyLocaleController extends GetxController {
  Locale initLocale = localeSharedPreferences!.getString('lang') == 'ar'
      ? Locale('ar')
      : Locale('en');
  void changeLanguage(String codeLanguage) {
    localeSharedPreferences!.setString('lang', codeLanguage);
    Locale locale = Locale(codeLanguage);
    Get.updateLocale(locale);
  }
}
