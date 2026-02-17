import 'package:flutter/widgets.dart';

 
extension WidgetsExtensions on Widget {
  Widget? scale(double scale) {
    //return AnimatedScale(duration: 0.seconds, scale: scale, child: this);
  }

  Widget? opacity(double opacity) {
  //  return AnimatedOpacity(duration: 0.seconds, opacity: opacity, child: this);
  }

  Widget hero(String tag) {
    return Hero(tag: tag, child: this);
  }

  Widget directionality([bool ltr = true]) {
    return Directionality(
        textDirection: ltr ? TextDirection.ltr : TextDirection.rtl,
        child: this);
  }
}

// extension RadiusEx on BorderRadiusDirectional {
//   BorderRadius get toBorderRadius => BorderRadius.only(
//       topLeft: ltr ? topStart : Radius.zero,
//       topRight: rtl ? topStart : Radius.zero,
//       bottomLeft: ltr ? bottomStart : Radius.zero,
//       bottomRight: rtl ? bottomStart : Radius.zero);
// }
