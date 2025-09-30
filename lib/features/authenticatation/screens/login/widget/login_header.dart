import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(height: 150,
            image: AssetImage(dark?TImages.lightAppLogo:TImages.darkAppLogo)),
        Text("Welcome Back", style: Theme.of(context).textTheme.headlineMedium,),
        Text("Welcome to the this that anndnbhs anshadh asnndh asnndhh", style: Theme.of(context).textTheme.bodyMedium,)
      ],
    );
  }
}
