import 'dart:ffi';
import 'package:e_commerce/features/authenticatation/screens/signup/email_verify.dart';
import 'package:get/get.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(

      ),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.only(
          bottom: TSizes.defaultSpace,
          left: TSizes.defaultSpace,
          right: TSizes.defaultSpace,),
        child: Column( crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Let's create your account", style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: TSizes.spaceBtwSections,),
            Form(child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: TextFormField(expands: false ,decoration: InputDecoration(prefixIcon: Icon(Iconsax.user_copy), labelText: "First Name")),),
                  SizedBox(width: TSizes.defaultSpace,),
                  Expanded(child: TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.user_copy), labelText: "Last Name"),),
                  )
                  ],),
                SizedBox(height: TSizes.spaceBtwInputFields,),
                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.user_copy), labelText: "Username"),),
                SizedBox(height: TSizes.spaceBtwInputFields,),

                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.mobile_copy), labelText: "E-Mail"),),
                SizedBox(height: TSizes.spaceBtwInputFields,),

                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.call_copy), labelText: "Phone Number"),),
                SizedBox(height: TSizes.spaceBtwInputFields,),

                TextFormField(decoration: InputDecoration(prefixIcon: Icon(Iconsax.password_check_copy), labelText: "Password", suffixIcon: Icon(Iconsax.eye_slash_copy)),),
                SizedBox(height: TSizes.spaceBtwSections/2,),
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value){}),
                    Text.rich(TextSpan(
                      children: [
                        TextSpan(text: "I agree to ", style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "Privacy Policy", style: Theme.of(context).textTheme.bodyMedium!.apply(
                          color: dark?TColors.white:TColors.primary,
                          decoration: TextDecoration.underline
                        )),
                        TextSpan(text: " and ", style: Theme.of(context).textTheme.bodySmall),
                        TextSpan(text: "Term of Use", style: Theme.of(context).textTheme.bodyMedium!.apply(
                            color: dark?TColors.white:TColors.primary,
                            decoration: TextDecoration.underline

                        )),

                      ]
                    )),
                    // Text("I agree to Privacy Policy and Term of Use",
                    //   style: Theme.of(context).textTheme.labelMedium,)
                ],),
                SizedBox(height: TSizes.spaceBtwSections/2,),
                SizedBox(width: double.infinity,child: ElevatedButton( onPressed: ()=> Get.to(VerifyEmailScreen()), child: Text("Create Accunt")),),
                SizedBox(height: TSizes.spaceBtwSections/2,),
                Row( mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(child:Divider(color: dark?TColors.grey: TColors.darkGrey, thickness: 0.5,indent: 60,endIndent: 5),),
                    Text("Or Sign up With", style: Theme.of(context).textTheme.labelMedium,),
                    Flexible(child:Divider(color: dark?TColors.grey: TColors.darkGrey, thickness: 0.5,indent: 5,endIndent: 60),),

                  ],
                ),
                SizedBox(height: TSizes.spaceBtwSections,),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container( decoration: BoxDecoration(border: Border.all(color: TColors.grey), borderRadius: BorderRadius.circular(100)),
                      child: IconButton(onPressed: (){}, icon: Image(
                          width: TSizes.iconMd,
                          height: TSizes.iconMd,
                          image: AssetImage(TImages.google))),),
                    SizedBox(width: TSizes.spaceBtwItems,),

                    Container( decoration: BoxDecoration(border: Border.all(color: TColors.grey), borderRadius: BorderRadius.circular(100)),
                      child: IconButton(onPressed: (){}, icon: Image(
                          width: TSizes.iconMd,
                          height: TSizes.iconMd,
                          image: AssetImage(TImages.facebook))),)
                  ],)

              ],
            ))
          ],
        ),),
      ),
    );
  }
}
