import 'package:e_commerce/common/styles/TShadowStyle.dart';
import 'package:e_commerce/common/styles/rounded_container.dart';
import 'package:e_commerce/common/widget/app_bar.dart';
import 'package:e_commerce/common/widget/primary_header_container.dart';
import 'package:e_commerce/home.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    final List<dynamic> brands = [
      {"image": TImages.brand_nike, "name": "Nike", "count": 256},
      {"image": TImages.brand_puma, "name": "Puma", "count": 120},
      {"image": TImages.brand_adidas, "name": "Adidas", "count": 150},
      {"image": TImages.brand_kenwood, "name": "Kenwood", "count": 98},
    ];
    return Scaffold(
      appBar: TAppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Store", style: Theme.of(context).textTheme.headlineMedium!.apply(color: dark? TColors.white: TColors.dark),),
          ],
        ),
        action: [TCartIcon(onPressed: (){},
          iconColor: dark? TColors.white: TColors.dark,
          containerColor: dark? TColors.white: TColors.dark,
          containerText: dark? TColors.dark: TColors.white,)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // TStoreAppBar(),
            SizedBox(height: TSizes.spaceBtwSections,),
            TSearchContainer(text: "Search in Store"),
            Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                  TSectionHeading(title: 'Featured Brands', showButton: true, textColor: dark?TColors.white:TColors.dark,),
                    GridView.builder(
                      padding: EdgeInsets.only(top: TSizes.spaceBtwItems),
                      itemCount: brands.length, // Example count, replace with your brand list length
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // 2 per row
                        crossAxisSpacing: TSizes.spaceBtwItems,
                        mainAxisSpacing: TSizes.spaceBtwItems,
                        childAspectRatio: 1.9, // tweak for card shape
                      ),
                      itemBuilder: (context, index) {
                        // Example data
                        final brand = brands[index];
                        return TBrandCard(
                          dark: dark,
                          imageUrl: brand["image"],
                          brandName: brand["name"]!,
                          productCount: brand["count"]!,
                        );
                      },
                    ),
                    SizedBox(height: TSizes.spaceBtwSections,),
                    ShoesBrandCard(dark: dark),
                    SizedBox(height: TSizes.spaceBtwSections,),
                    ShoesBrandCard(dark: dark),
                    SizedBox(height: TSizes.spaceBtwSections,),
                    ShoesBrandCard(dark: dark),

                  ],
                ),
            )
          ],
        ),
      ),
    );
  }
}

class ShoesBrandCard extends StatelessWidget {
  const ShoesBrandCard({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(1),
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        color: dark? TColors.white: TColors.darkGrey,
        borderRadius: BorderRadius.circular(TSizes.productImageRadius),
        boxShadow: [TShadowStyle.horizontalProductShadow]
      ),
      child: Container(
        padding: EdgeInsets.only(left: 20, top: 30, bottom: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark? TColors.grey:TColors.white
        ),
        child:Column(
          children: [
            Row(
              children: [
                SizedBox(width: 40,child: Image(image: AssetImage(TImages.brand_nike), color: dark? TColors.white: TColors.dark, fit: BoxFit.fill,)),
                SizedBox(width: TSizes.md,),
                Column(crossAxisAlignment:  CrossAxisAlignment.start,
                  children: [
                    Row(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Nike", style: Theme.of(context).textTheme.bodyMedium,),
                        SizedBox(width: TSizes.xs,),
                        Icon(Iconsax.verify, color: TColors.primary, size: TSizes.md,)
                      ],
                    ),
                    Text(
                      "257 Products",
                      style: Theme.of(context).textTheme.bodySmall
                    )
                  ],
                )
              ],
            ),
            SizedBox(height: TSizes.spaceBtwSections,),
            Row(
              children: [
                Container(
                height: 100,
                width: 105,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(TSizes.productImageRadius),
                      color: dark? TColors.white:TColors.grey.withOpacity(0.3)
                  ),
                  child: SizedBox(width: 60,child: Image(image: AssetImage(TImages.product1), fit: BoxFit.fill,)),
                ),
                SizedBox(width: 7,),
                Container(
                    height: 100,
                    width: 105,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(TSizes.productImageRadius),
                      color: dark? TColors.white:TColors.grey.withOpacity(0.3)
                  ),
                  child: SizedBox(width: 60,child: Image(image: AssetImage(TImages.product2), fit: BoxFit.fill,)),
                ),
                SizedBox(width: 7,),
                Container(
                  height: 100,
                  width: 105,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(TSizes.productImageRadius),
                      color: dark? TColors.white:TColors.grey.withOpacity(0.3)
                  ),
                  child: SizedBox(width: 60,child: Image(image: AssetImage(TImages.product3), fit: BoxFit.fill,)),
                )
              ],
            )

          ],
        )
      ),
    );
  }
}

class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,
    required this.dark, required this.imageUrl, required this.brandName, required this.productCount,
  });

  final bool dark;
  final String imageUrl;
  final String brandName;
  final int productCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
          boxShadow: [TShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark? TColors.white: TColors.grey
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark? TColors.black: TColors.white
        ),
        padding: EdgeInsets.symmetric(horizontal: 12  , vertical: 15),
        child: Row( mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(width: 40,child: Image(image: AssetImage(imageUrl), color: dark? TColors.white: TColors.dark, fit: BoxFit.fill,)),
            SizedBox(width: TSizes.sm,),
            Column(crossAxisAlignment:  CrossAxisAlignment.start,
              children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(brandName, style: Theme.of(context).textTheme.bodyMedium,),
                    SizedBox(width: TSizes.xs,),
                    Icon(Iconsax.verify, color: TColors.primary, size: TSizes.md,)
                  ],
                ),
                SizedBox(
                  width: 90,   // give it a fixed or relative width
                  child: Text(
                    "$productCount Products",
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

              ],
            )
          ],
        ),
      ),
    );
  }
}


class TStoreAppBar extends StatelessWidget {
  const TStoreAppBar({
    super.key, this.textColor= TColors.grey, this.secondLine = true, this.iconColor = TColors.white
  });
  final Color? textColor;
  final Color iconColor;
  final bool? secondLine;

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return TAppBar(
      title: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Store", style: Theme.of(context).textTheme.headlineMedium!.apply(color: dark? TColors.white: TColors.dark),),
        ],
      ),
      action: [TCartIcon(onPressed: (){},
        iconColor: dark? TColors.white: TColors.dark,
      containerColor: dark? TColors.white: TColors.dark,
      containerText: dark? TColors.dark: TColors.white,)],
    );
  }
}
