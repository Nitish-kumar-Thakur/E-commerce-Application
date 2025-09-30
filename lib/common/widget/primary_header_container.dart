import 'package:e_commerce/common/widget/circular_container.dart';
import 'package:e_commerce/common/widget/curve_edges_widget.dart';
import 'package:e_commerce/home.dart';
import 'package:e_commerce/util/constants/colors.dart';
import 'package:flutter/material.dart';

class TPrimaryHeaderContainer extends StatelessWidget {
  const TPrimaryHeaderContainer({
    super.key, required this.child,
  });
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TCurveEdgesWidget(
      child: Container(
        color: TColors.primary,
        padding: EdgeInsets.all(0),
        child: SizedBox( height: 350,
          child: Stack(
            children: [
              Positioned(top:-150, right: -250, child: TCircularContainer()),
              Positioned(top:100, right: -300, child: TCircularContainer()),
              child
            ],
          ),),),);
  }
}