import 'package:e_commerce/features/authenticatation/screens/login/login_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController{
  static OnBoardingController get instance => Get.find();
  /// Variable
  final pageController = PageController();
  Rx<int> currentPageIndex = 0.obs;

  void updatePageIndicator(index) {
    print("current value: ${currentPageIndex.value}");
    currentPageIndex.value = index;
  }

  void dotNavigationClick(index) {
    print("current value1: ${currentPageIndex.value}");

    currentPageIndex.value = index;
    print("current value2: ${currentPageIndex.value}");
    // double value = index as double;
    pageController.jumpToPage(index);
    print("current value3: ${currentPageIndex.value}");
  }
  void nextPage() {
    //
    print("current value: ${currentPageIndex.value}");
    if(currentPageIndex.value == 2){
      Get.to(LoginPage());
    }
    else{
      int page = currentPageIndex.value+1;
      pageController.jumpToPage(page);
    }
  }
  void skipPage() {
    currentPageIndex.value = 2;
    print("current value: ${currentPageIndex.value}");
    pageController.jumpToPage(2);
  }
}