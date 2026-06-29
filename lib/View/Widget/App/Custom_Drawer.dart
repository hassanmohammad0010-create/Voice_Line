import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Shared/Loding_Controller.dart';
import 'package:hassontest/Function/Auth/Logout_Function.dart';
import 'package:hassontest/Locale/Locale_Controller.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Drop_Down.dart';

import 'package:hassontest/View/Widget/Shared/Custom_Loding_Indicator.dart';
import 'package:hassontest/main.dart';

// ignore: must_be_immutable
class CustomDrawer extends StatelessWidget {
  CustomDrawer({super.key});
  LoadingIndcatorController loadingIndcatorController = Get.put(
    LoadingIndcatorController(),
  );
  // MyLocaleController myLocaleController = Get.find();
  @override
  Widget build(BuildContext context) {
    MyLocaleController myLocaleController = Get.find();
    return GetBuilder<LoadingIndcatorController>(
      builder: (controller) {
        return Stack(
          children: [
            Drawer(
              elevation: 4,
              backgroundColor: Colors.white,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Container(
                    height: 280,
                    color: constColor,
                    alignment: AlignmentGeometry.center,
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    child: Image.asset(
                      'assets/Image/Auth_Image/Company-amico.png',
                      height: 250,
                    ),
                  ),
                  SizedBox(height: 8),
                  CustomDropDown(
                    itemList: ['Arabic'.tr, 'English'.tr],
                    selectedItem:
                        localeSharedPreferences!.getString('lang') == 'ar'
                        ? 'Arabic'.tr
                        : 'English'.tr,
                    hintText: 'Language'.tr,
                    icon: Icon(Icons.language),
                    onChanched: (data) async {
                      if (data!.tr == 'Arabic'.tr) {
                        myLocaleController.changeLanguage('ar');
                      } else {
                        myLocaleController.changeLanguage('en');
                      }
                    },
                  ),
                  ListTile(
                    title: Text(
                      "Dark Mode".tr,
                      style: const TextStyle(
                        fontFamily: gabriela,
                        fontSize: 20,
                        color: constColor,
                      ),
                    ),
                    onTap: () {
                      // Handle navigation
                    },
                  ),

                  const Divider(
                    color: constColor,
                    thickness: 1,
                    endIndent: 16,
                    indent: 16,
                  ),
                  ListTile(
                    title: Text(
                      "Logout".tr,
                      style: const TextStyle(
                        fontFamily: gabriela,
                        fontSize: 20,
                        color: constColor,
                      ),
                    ),
                    onTap: () async {
                      controller.isLoading();
                      await logoutFunction();
                      controller.isntLoading();
                    },
                  ),
                ],
              ),
            ),
            CustomLoadingIndicator(load: controller.load),
          ],
        );
      },
    );
  }
}
