import 'package:e_commerce/features/authenticatation/screens/login/login_page.dart';
import 'package:e_commerce/features/authenticatation/screens/login/reset_password_screen.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';


class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(onPressed:()=> Get.offAll(LoginPage()), icon: Icon(CupertinoIcons.clear))],
      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
        child: Column( crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(TTexts.tForgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: TSizes.spaceBtwItems,),
            Text(TTexts.tForgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium,),
            SizedBox(height: TSizes.spaceBtwSections*2,),
            Form(child: Column(
              children: [
                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.direct_right_copy,), labelText: "E-mail"),),
                SizedBox(height: TSizes.spaceBtwSections,),
                SizedBox(width:double.infinity, child: ElevatedButton(onPressed: ()=> Get.off(ResetPasswordScreen()), child: Text("Submit")),)

              ],
            ))

          ],
        ),),
      ),
    );
  }
}
