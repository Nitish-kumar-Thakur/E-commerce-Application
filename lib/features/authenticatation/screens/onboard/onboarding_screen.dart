import 'package:e_commerce/features/authenticatation/controllers/onboarding_controller.dart';
import 'package:e_commerce/features/authenticatation/screens/onboard/widgets/dot_navigation.dart';
import 'package:e_commerce/features/authenticatation/screens/onboard/widgets/navigation_arrow.dart';
import 'package:e_commerce/features/authenticatation/screens/onboard/widgets/on_boarding_widget.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              OnBoardingWidget(image: TImages.onboarding1, title: TTexts.tOnBoardingTitle1, subTitle: TTexts.tOnBoardingSubTitle1),
              OnBoardingWidget(image: TImages.onboarding2, title: TTexts.tOnBoardingTitle2, subTitle: TTexts.tOnBoardingSubTitle2),
              OnBoardingWidget(image: TImages.onboarding3, title: TTexts.tOnBoardingTitle3, subTitle: TTexts.tOnBoardingSubTitle3)
            ],
          ),
          Positioned(top: TDeviceUtils.getAppBarHeight(), right: TSizes.defaultSpace,
              child: TextButton(onPressed: () => OnBoardingController.instance.skipPage(), child: Text("Skip"))),
          DotNavigation(),
          NavigationArrow()
        ],
      ),
    );
  }
}






