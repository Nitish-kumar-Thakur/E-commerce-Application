import 'package:e_commerce/features/authenticatation/controllers/login_controller.dart';
import 'package:e_commerce/features/authenticatation/screens/login/forget_password_screen.dart';
import 'package:e_commerce/navigation_bar.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:get/get.dart';


class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(child: Column(
      children: [
        TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.direct_right_copy,), labelText: "E-mail"),),
        SizedBox(height: TSizes.spaceBtwInputFields,),
        TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.password_check_copy,), labelText: "Password", suffixIcon: Icon(Iconsax.eye_slash_copy)),),
        SizedBox(height: TSizes.spaceBtwInputFields,),
        Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(children: [
              Checkbox(value: true, onChanged: (value){
              }),
              Text("Remember me", style: Theme.of(context).textTheme.bodyMedium,),
            ],),
            TextButton(onPressed: ()=> Get.offAll(ForgetPasswordScreen()), child: Text("Forget Password?", style: Theme.of(context).textTheme.bodyMedium,))
          ],),
        SizedBox(height: TSizes.spaceBtwSections,),
        SizedBox(width: double.infinity, child: ElevatedButton(onPressed: ()=> Get.offAll(NavigationMenu()), child: Text("Sign in")),),
        SizedBox(height: TSizes.spaceBtwSections/2,),
        SizedBox(width: double.infinity, child: OutlinedButton(onPressed: () => LoginController.createAccount(), child: Text("Create account")),),
        SizedBox(height: TSizes.spaceBtwItems,),
      ],
    ));
  }
}
