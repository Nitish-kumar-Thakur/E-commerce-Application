import 'package:e_commerce/common/styles/TShadowStyle.dart';
import 'package:e_commerce/common/styles/rounded_container.dart';
import 'package:e_commerce/home.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class TProductVerticalCard extends StatelessWidget {
  const TProductVerticalCard({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Container(
      width: 180,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        boxShadow: [TShadowStyle.verticalProductShadow],
        borderRadius: BorderRadius.circular(TSizes.productImageRadius),
        color: dark? TColors.darkerGrey: TColors.white
      ),
      child: Column(
        children: [
          TRoundedContainer(height: 180,
          padding: EdgeInsets.all(TSizes.sm),
          backgroundColor: dark?TColors.dark:TColors.grey.withOpacity(0.7),
          child: Stack(
            children: [
              TRoundedImage(image: image),
              Positioned(top: 12,
                child: TRoundedContainer(
                  radius: TSizes.sm,
                  backgroundColor: TColors.secondary.withOpacity(0.8),
                  padding: EdgeInsets.symmetric(horizontal:  TSizes.sm, vertical: TSizes.xs),
                  child: Text("25%", style: Theme.of(context).textTheme.labelLarge!.apply(color: dark?TColors.white: TColors.dark),),
                ),
              ),
              Positioned(top: 0, right: 0,
                child: TCircularICon(dark: dark, icon: Iconsax.heart_copy, onPressed: () {}, color: TColors.red)
              ),
            ],
          ),),
          SizedBox(height: TSizes.spaceBtwItems/2,),
          Padding(padding: EdgeInsets.only(left: TSizes.sm),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Green Nike Sports Shoe", style: Theme.of(context).textTheme.labelSmall,),
              SizedBox(height: TSizes.spaceBtwItems/2,),
              Row(
                children: [
                  Text("Nike", style: Theme.of(context).textTheme.bodySmall,),
                  SizedBox(width: TSizes.xs,),
                  Icon(Iconsax.verify, color: TColors.primary, size: TSizes.md,)
                ],
              ),
            ],
          ),),
          Padding(padding: EdgeInsets.only(left: TSizes.sm),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹500 - ₹1000", style: Theme.of(context).textTheme.bodyLarge,),
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(TSizes.md), bottomRight: Radius.circular(TSizes.md) ),
                      color: TColors.black
                  ),
                  child: IconButton(onPressed: (){}, icon: Icon(Iconsax.add_copy, color: TColors.white,), ),
                )
              ],
            ),)
        ],
      ),
    );
  }
}

class TCircularICon extends StatelessWidget {
  const TCircularICon({
    super.key,
    required this.dark, this.width, this.height, this.size= TSizes.lg, this.color, required this.onPressed, required this.icon,
  });
  final double? width, height, size;
  final bool dark;
  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: dark? TColors.black.withOpacity(0.9): TColors.white.withOpacity(0.9)
      ),
      child: IconButton(onPressed: onPressed, icon: Icon(icon, color: color, size: size,)),
    );
  }
}
