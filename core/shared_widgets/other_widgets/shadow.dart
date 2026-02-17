import 'dart:ui';

import 'package:flutter/material.dart';

 
class Shadowed extends StatelessWidget {
  const Shadowed(
      {super.key,
      required this.child,
      this.offset = const Offset(0, 3),
      this.color = const Color(0xffC1C1C1),
      this.opacity = .3,
      this.sigma = 0});
  final Widget child;
  final Offset offset;
  final double sigma;
  final double opacity;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Transform.translate(
          offset: offset,
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaY: sigma, sigmaX: sigma),
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.transparent,
                  width: 0,
                ),
              ),
              child: Opacity(
                opacity: opacity,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(color, BlendMode.srcATop),
                  child: child,
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class AppShadow extends StatelessWidget {
  const AppShadow(
      {super.key, required this.child, this.withShadow = true, this.radius});
  final Widget child;
  final BorderRadius? radius;
  final bool withShadow;
  @override
  Widget build(BuildContext context) {
    if (!withShadow) return child;
    return PhysicalModel(
      borderRadius: radius ?? BorderRadius.circular(10),
      color: Colors.transparent,
      elevation: 5.0,
      shadowColor: const Color(0xffEDEDED),
      child: child,
    );
  }
}
