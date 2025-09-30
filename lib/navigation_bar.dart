import 'package:e_commerce/home.dart';
import 'package:e_commerce/store_page.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        ()=> NavigationBar(
            height: 80,
            elevation: 0,
            selectedIndex: controller.selectedIndex.value,
            onDestinationSelected: (index)=> controller.selectedIndex.value=index,
            // backgroundColor: dark?TColors.black:TColors.white,
            // indicatorColor: dark?TColors.black.withOpacity(0.1):TColors.white.withOpacity(0.1),
            destinations: [
          NavigationDestination(icon: Icon(Iconsax.home_copy), label: "Home"),
          NavigationDestination(icon: Icon(Iconsax.shop_copy), label: "Store"),
          NavigationDestination(icon: Icon(Iconsax.heart_copy), label: "Wishlist"),
          NavigationDestination(icon: Icon(Iconsax.user_copy), label: "Profile"),
        ]),
      ),
      body: Obx(()=> controller.screen[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController{
  final Rx<int> selectedIndex= 0.obs;
  final screen = [const Home(), StorePage(),Container(color: Colors.green,),Container(color: Colors.purple,),];
}
