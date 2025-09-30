import 'package:e_commerce/features/authenticatation/screens/signup/sign_up.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController{
  static final pageController = PageController();

  static void createAccount(){
    Get.to(SignUp());
  }

}