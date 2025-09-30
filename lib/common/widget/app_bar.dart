import 'package:e_commerce/util/constants/sizes.dart';
import 'package:e_commerce/util/device/device_utility.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';


class TAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TAppBar({super.key,
    this.title,
    this.showBackArrow = false,
    this.leadingIcon,
    this.action,
    this.leadingOnPressed
  });

  final Widget? title;
  final bool showBackArrow;
  final IconData? leadingIcon;
  final List<Widget>? action;
  final VoidCallbackAction? leadingOnPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: TSizes.md),
    child: AppBar(
      automaticallyImplyLeading: false,
      leading: showBackArrow?
      IconButton(onPressed: ()=> Get.back(), icon: Icon(Iconsax.arrow_left_copy)):
      leadingIcon !=null ? IconButton(onPressed: ()=> leadingOnPressed, icon: Icon(leadingIcon)): null,
      title: title,
      actions: action,
    ),);
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(TDeviceUtils.getAppBarHeight()); 
}
