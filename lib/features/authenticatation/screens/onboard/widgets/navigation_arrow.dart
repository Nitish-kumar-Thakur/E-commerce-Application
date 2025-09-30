import 'package:e_commerce/features/authenticatation/controllers/onboarding_controller.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/device/device_utility.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
class NavigationArrow extends StatelessWidget {
  const NavigationArrow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Positioned(bottom: TDeviceUtils.getBottomNavigationBarHeight(), right: TSizes.defaultSpace, child: ElevatedButton(style: ElevatedButton.styleFrom(shape: CircleBorder()), onPressed: () => OnBoardingController.instance.nextPage(), child: Icon(Iconsax.arrow_right_3_copy)));
  }
}