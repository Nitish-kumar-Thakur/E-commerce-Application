import 'package:e_commerce/util/custom_clip_edges.dart';
import 'package:flutter/material.dart';

class TCurveEdgesWidget extends StatelessWidget {
  const TCurveEdgesWidget({
    super.key, this.child,
  });
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
        clipper: CustomClipEdges(),
        child: child
    );
  }
}