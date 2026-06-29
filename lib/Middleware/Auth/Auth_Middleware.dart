import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/View/App/Main_App_Page.dart';
import 'package:hassontest/View/Auth/Reception_Page.dart';
import 'package:hassontest/main.dart';

class AuthMaddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    return tokenSharedPreferences!.getString(token)!.isEmpty
        ? RouteSettings(name: ReceptionPage().pageName)
        : RouteSettings(name: MainAppPage().pageName);
  }
}
