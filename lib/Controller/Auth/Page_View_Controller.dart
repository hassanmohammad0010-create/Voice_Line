import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PageControllerX extends GetxController {
  // PageController to control the PageView
  final pageController = PageController();

  //  index
  var currentPage = 0.obs;

  // Method to change page
  void changePage(int index) {
    currentPage.value = index;
    pageController.jumpToPage(index);
    update();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  int returnCurrentPage() {
    update();
    return currentPage.value;
  }
}
