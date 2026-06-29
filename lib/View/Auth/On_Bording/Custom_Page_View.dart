import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Auth/Page_View_Controller.dart';
import 'package:hassontest/View/App/Main_App_Page.dart';
import 'package:hassontest/View/Widget/Auth/Custom_Dots_Indecator.dart';
import 'package:hassontest/View/Widget/Auth/Custom_View_Component.dart';
import 'package:hassontest/View/Widget/Shared/Custom_Buttom.dart';

class CustomPageView extends StatelessWidget {
  CustomPageView({super.key});
  final String pageName = '/CustomPageView';
  final PageControllerX controller = Get.put(PageControllerX());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: PageView(
              physics: const NeverScrollableScrollPhysics(),
              controller: controller.pageController,
              onPageChanged: (index) {
                controller.currentPage.value = index;
              },
              children: [
                CustomViewComponent(
                  imagePath: 'assets/Image/Auth_Image/On_Bording_1.png',
                  title: 'File a complaint'.tr,
                  text:
                      'Share your problem with us so we can help you solve it quickly.'
                          .tr,
                ),
                CustomViewComponent(
                  imagePath: 'assets/Image/Auth_Image/On_Bording_2.png',
                  title: 'Attach files'.tr,
                  text:
                      'You can attach photos and PDF files related to the complaint.'
                          .tr,
                ),
                CustomViewComponent(
                  imagePath: 'assets/Image/Auth_Image/On_Bording_3.png',
                  title: 'Follow up  the complaint'.tr,
                  text:
                      'Check the status of your complaint easily and transparently at any time.'
                          .tr,
                ),
              ],
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 180),
              child: CustomDotsIndecator(),
            ),
          ),
          Align(
            alignment: AlignmentGeometry.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 100),
              child: GetBuilder<PageControllerX>(
                builder: (controller) {
                  return CustomButtom(
                    title: controller.currentPage.value == 2
                        ? 'Get Started'.tr
                        : 'Next'.tr,
                    onTap: () {
                      controller.currentPage.value < 2
                          ? controller.changePage(
                              controller.currentPage.value + 1,
                            )
                          : Get.offAllNamed(MainAppPage().pageName);
                    },
                  );
                },
              ),
            ),
          ),
          GetBuilder<PageControllerX>(
            builder: (controller) {
              return Visibility(
                visible: controller.currentPage.value < 2,
                child: Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 40,
                    ),
                    child: GestureDetector(
                      onTap: () {
                        Get.offAllNamed(MainAppPage().pageName);
                      },
                      child: Text(
                        'Skip'.tr,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: abhayaLibre,
                          fontWeight: FontWeight.bold,
                          fontSize: 36,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
