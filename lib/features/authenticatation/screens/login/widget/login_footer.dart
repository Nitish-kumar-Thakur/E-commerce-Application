import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:flutter/material.dart';

class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key, this.dark});
  final dark;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [Row( mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(child:Divider(color: dark?TColors.grey: TColors.darkGrey, thickness: 0.5,indent: 60,endIndent: 5),),
          Text("Or Sign in With", style: Theme.of(context).textTheme.labelMedium,),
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
          ],)],
    );
  }
}
