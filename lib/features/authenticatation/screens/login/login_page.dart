import 'package:e_commerce/features/authenticatation/screens/login/widget/login_footer.dart';
import 'package:e_commerce/features/authenticatation/screens/login/widget/login_form.dart';
import 'package:e_commerce/features/authenticatation/screens/login/widget/login_header.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/enums.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/device/device_utility.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool dark = THelperFunctions.isDarkMode(context);
    return  Scaffold(
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.only(
          top: TSizes.appBarHeight,
          bottom: TSizes.defaultSpace,
          left: TSizes.defaultSpace,
          right: TSizes.defaultSpace,
        ),
        child: Column(
          children: [
            LoginHeader(dark: dark),
            const SizedBox(height: TSizes.spaceBtwInputFields,),
            LoginForm(),
            LoginFooter(dark: dark,)
          ],
        ),),
      ),
    );
  }
}
