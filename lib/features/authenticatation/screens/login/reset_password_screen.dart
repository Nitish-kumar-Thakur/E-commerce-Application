import 'package:e_commerce/features/authenticatation/screens/login/login_page.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed:()=> Get.offAll(LoginPage()), icon: Icon(CupertinoIcons.clear))
        ],
      ),
      body: SingleChildScrollView(
          child: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
            child: Column( crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(child: Image(image: AssetImage(TImages.mail), width: THelperFunctions.screenWidth()* 0.6,),),
                SizedBox(height: TSizes.spaceBtwSections,),
                Text("Password Reset Email Sent", style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,),
                SizedBox(height: TSizes.spaceBtwItems,),
                Text("someone@someone.com", style: Theme.of(context).textTheme.labelLarge,),
                SizedBox(height: TSizes.spaceBtwItems,),
                Text(TTexts.confirmEmailSubTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,),
                SizedBox(height: TSizes.spaceBtwSections,),
                SizedBox(width: double.infinity,
                  child: ElevatedButton(onPressed: ()=> Get.to(LoginPage()), child: Text("Done")),),
                SizedBox(height: TSizes.spaceBtwItems,),
                SizedBox(child: TextButton(onPressed: (){}, child: Text(TTexts.tResendEmailLink)),)
              ],
            ),)
      ),
    );
  }
}
