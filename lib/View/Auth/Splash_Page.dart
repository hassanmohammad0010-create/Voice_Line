import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/route_manager.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Auth/Splash_View_Controller.dart';

// ignore: must_be_immutable
class SplashViewPage extends StatelessWidget {
  SplashViewPage({super.key});
  final String pageName = '/SplashViewPage';
  SplashViewController splashViewController = Get.put(SplashViewController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: constColor,
      body: GetBuilder<SplashViewController>(
        builder: (controller) {
          return Center(child: Image.asset(logoImage, height: 700));
        },
      ),
    );
  }
}
