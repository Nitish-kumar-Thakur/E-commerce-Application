import 'package:carousel_slider/carousel_slider.dart';
import 'package:e_commerce/common/widget/app_bar.dart';
import 'package:e_commerce/common/widget/primary_header_container.dart';
import 'package:e_commerce/common/widget/product_cards/TProductVerticalCard.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:e_commerce/util/constants/image_strings.dart';
import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/constants/text_strings.dart';
import 'package:e_commerce/util/device/device_utility.dart';
import 'package:e_commerce/util/helper/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int activeIndex =0;
  final List<dynamic> banner=[
    TImages.banner1,
    TImages.banner2,
    TImages.banner3
  ];
  final List<String> products = [
    TImages.product1,
    TImages.product2,
    TImages.product3,
    TImages.product1,
    TImages.product2,
    TImages.product3,
    TImages.product1,
    TImages.product2,
  ];
  @override
  Widget build(BuildContext context) {
    final dark= THelperFunctions.isDarkMode(context);
    return Scaffold(
       body: SingleChildScrollView(
         child: Column(
           children: [
             TPrimaryHeaderContainer(
               child: Column(
                 children: [
                   THomeAppBar(),
                   SizedBox(height: TSizes.spaceBtwItems,),
                   TSearchContainer(text: 'Search in Store', showBorder: false,),
                   Padding(padding: EdgeInsets.only(left:TSizes.defaultSpace),
                     child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         TSectionHeading(title: 'Popular Categories', textColor: dark?TColors.dark:TColors.white,),
                         SizedBox(height: TSizes.spaceBtwItems,),
                         THomeCategories()
                       ],
                     ),
                   ),
                 ],
               ),),
             Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
               child: Column(
                 children: [
                   TPromoSlider(banner: banner),
                   TSectionHeading(title: 'Popular Products', showButton: true, textColor: dark?TColors.white:TColors.dark,),
                   // TProductVerticalCard(),
                   GridView.builder(
                     shrinkWrap: true, // ✅ fixes infinite height inside Column
                     physics: const NeverScrollableScrollPhysics(), // ✅ avoid nested scrolling
                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                       crossAxisCount: 2,
                       crossAxisSpacing: 12,
                       mainAxisSpacing: 12,
                       childAspectRatio: 0.6,
                     ),
                     itemCount: products.length,
                     itemBuilder: (context, index) {
                       return TProductVerticalCard(image: products[index]);
                     },
                   )
                 ]
               ),
             ),
           ],
         ),
       ),
    );
  }
}
class TPromoSlider extends StatefulWidget {
  const TPromoSlider({super.key, required this.banner});
  final List<dynamic> banner;

  @override
  State<TPromoSlider> createState() => _TPromoSliderState();
}

class _TPromoSliderState extends State<TPromoSlider> {
  int activeIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          CarouselSlider.builder(
              itemCount:widget.banner.length,
              options: CarouselOptions(
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 5),
                viewportFraction: 1,
                onPageChanged: (index, reason) {
                  setState(() => activeIndex = index);
                },
              ),
              itemBuilder:(context, index, realIndex){
                return TRoundedImage(image: widget.banner[index],);
              } ),
          SizedBox(height: 10,),
          AnimatedSmoothIndicator(
            activeIndex: activeIndex,
            count: widget.banner.length,
            effect: ExpandingDotsEffect(
              dotHeight: 10,
              dotWidth: 10,
              expansionFactor: 4,
              spacing: 6,
              activeDotColor: TColors.primary,
              dotColor: Colors.blue.shade200.withOpacity(0.5),
            ),
          ),
        ]
    );
  }
}

class TRoundedImage extends StatelessWidget {
  const TRoundedImage({
    super.key, required this.image,
  });
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(TSizes.md)),
    child: ClipRRect( borderRadius:BorderRadius.circular(TSizes.md),
      child: Image(image: AssetImage(image), fit: BoxFit.contain,),),);
  }
}

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox( height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_,index){
          return TVerticalImageWidget(image: TImages.kuch, title: "Shoes", onTap: (){},);

        },

      ),
    );
  }
}

class TVerticalImageWidget extends StatelessWidget {
  const TVerticalImageWidget({
    super.key, required this.image,
    required this.title,
    this.textColor= TColors.white,
    this.backgroundColor= TColors.white,
    this.onTap,
  });
  final String image, title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(padding: EdgeInsets.only(right:TSizes.spaceBtwItems),
        child: Column(
          children: [
            Container( width: 56, height: 56,
              padding: EdgeInsets.all(TSizes.sm),
              decoration: BoxDecoration(
                  color: backgroundColor??(dark? TColors.dark:TColors.white),
                  borderRadius: BorderRadius.circular(100)),
            child: Center(
              child: Image(
                image:
                AssetImage(image), fit: BoxFit.cover, color: dark? TColors.dark :TColors.dark,)
              ,),),
            SizedBox(height: TSizes.spaceBtwItems/2,),
            SizedBox(width: 55,
                child: Text("shoes Categories",style: Theme.of(context).textTheme.labelMedium!.apply(color: dark? TColors.dark:TColors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,))
          ],
        ),
      ),
    );
  }
}

class TSectionHeading extends StatelessWidget {
  const TSectionHeading({
    super.key, this.textColor, required this.title, this.buttonTitle="View all", this.showButton= false, this.onPressed,
  });
  final Color? textColor;
  final String title, buttonTitle;
  final bool showButton;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall!.apply(color: textColor),maxLines: 1, overflow: TextOverflow.ellipsis,),
        if(showButton) TextButton(onPressed: onPressed, child: Text(buttonTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: TColors.primary),))
      ],
    );
  }
}

class TSearchContainer extends StatelessWidget {
  const TSearchContainer({
    super.key, required this.text, this.icon, this.showBackground=true, this.showBorder=true, this.onTap,
  });
  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(padding: EdgeInsets.all(TSizes.defaultSpace),
        child:Container(width: TDeviceUtils.getScreenWidth(context),
          padding: EdgeInsets.all(TSizes.md),
          decoration: BoxDecoration(
              color: showBackground? dark?TColors.dark:TColors.white:Colors.transparent,
              border: showBorder?Border.all(color: TColors.grey,):null,
              borderRadius: BorderRadius.circular(TSizes.cardRadiusLg)
          ),
          child: Row(
            children: [Icon(Iconsax.search_normal_copy, color:dark? TColors.white: TColors.darkerGrey,),
              SizedBox(width: TSizes.defaultSpace,),
              Text(text, style: Theme.of(context).textTheme.bodySmall!.apply(color: dark? TColors.white: TColors.darkerGrey),)
            ],
          ),),
      ),
    );
  }
}

class THomeAppBar extends StatelessWidget {
  const THomeAppBar({
    super.key, this.textColor= TColors.grey, this.secondLine = true, this.iconColor = TColors.white
  });
  final Color? textColor;
  final Color iconColor;
  final bool? secondLine;

  @override
  Widget build(BuildContext context) {
    return TAppBar(
      title: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(TTexts.homeAppbarTitle, style: Theme.of(context).textTheme.labelMedium!.apply(color: textColor),),
          Text(TTexts.homeAppbarSubTitle, style: Theme.of(context).textTheme.headlineSmall!.apply(color: TColors.white),)
        ],
      ),
      action: [TCartIcon(onPressed: (){}, iconColor: iconColor,)],
    );
  }
}

class TCartIcon extends StatelessWidget {
  const TCartIcon({
    super.key,required this.iconColor, required this.onPressed, this.containerColor=TColors.black, this.containerText =TColors.white,
  });
  final Color iconColor;
  final VoidCallback onPressed;
  final Color? containerColor;
  final Color? containerText;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        IconButton(onPressed: onPressed, icon: Icon(Iconsax.shopping_bag_copy, color: iconColor,)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(100),
            color: containerColor),
            child: Center(child: Text("2", style: Theme.of(context).textTheme.labelLarge!.apply(color: containerText, fontSizeFactor: 0.8),),),
          ),
        )
      ],
    );
  }
}





