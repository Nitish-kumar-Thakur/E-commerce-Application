import 'package:e_commerce/features/authenticatation/screens/login/login_page.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.only(
        top: TSizes.appBarHeight,
        bottom: TSizes.defaultSpace,
          right: TSizes.defaultSpace,
          left: TSizes.defaultSpace
      )*2,
      child: Column(
        children: [
          Center(child: Image(image: AssetImage(TImages.sucessmail), width: THelperFunctions.screenWidth()* 0.6,),),
          SizedBox(height: TSizes.spaceBtwSections,),
          Text(TTexts.yourAccountCreatedTitle, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),

          SizedBox(height: TSizes.spaceBtwItems,),
          Text(TTexts.yourAccountCreatedSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
          SizedBox(height: TSizes.spaceBtwSections,),
          SizedBox(width: double.infinity,
            child: ElevatedButton(onPressed: ()=> Get.to(LoginPage()), child: Text(TTexts.tContinue)),),
        ],
      ),),
    );
  }
}
