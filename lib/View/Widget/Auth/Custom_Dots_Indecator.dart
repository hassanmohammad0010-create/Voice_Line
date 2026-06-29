import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:hassontest/Const/const.dart';
import 'package:hassontest/Controller/Auth/Page_View_Controller.dart';

class CustomDotsIndecator extends StatelessWidget {
  CustomDotsIndecator({super.key});
  final String pageName = '/CustomDotsIndecator';
  final PageControllerX controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return GestureDetector(
            onTap: () => controller.changePage(index),
            child: Container(
              margin: EdgeInsets.all(4),
              width: 12,
              height: 15,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: controller.currentPage.value == index
                    ? constColor
                    : Colors.white,
              ),
            ),
          );
        }),
      ),
    );
  }
}
