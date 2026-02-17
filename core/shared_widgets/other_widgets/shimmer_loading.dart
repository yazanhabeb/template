 import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
  import 'package:shimmer/shimmer.dart';

 import '../../extensions/extensions.dart';

class ShimmerWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final BorderRadiusGeometry? borderRadiusGeometry;
  final Color? color;

  const ShimmerWidget.card(
      {super.key,
      this.height,
      this.width,
      this.borderRadiusGeometry,
      this.color});

  @override
  Widget build(BuildContext context) {
    final container = Container(
      height: height,
      width: width,
      decoration: ShapeDecoration(
        color: color ?? Colors.grey[300],
        shape: RoundedRectangleBorder(
          borderRadius: borderRadiusGeometry ?? BorderRadius.circular(100),
        ),
      ),
    );
    return Visibility(
      replacement: container,
      child: Shimmer.fromColors(
        highlightColor: context.primaryColor.withOpacity(.4),
        baseColor: context.primaryColor.withOpacity(.2),
        child: container,
      ),
    );
  }
}

class Shimmered extends StatelessWidget {
  const Shimmered(
      {super.key, required this.child, this.loading = true, this.colors});
  final Widget child;
  final bool loading;
  final (Color baseColor, Color highlightColor)? colors;

  @override
  Widget build(BuildContext context) {
    return Visibility(
        replacement: child,
        visible: loading,
        child: Shimmer.fromColors(
            period:const Duration(milliseconds: 1500),
            highlightColor: colors?.$2 ?? Colors.grey[100]!,
            baseColor: colors?.$1 ?? Colors.grey[300]!,
            child: IgnorePointer(ignoring: true, child: child)));
  }
}
/*
class TextLoading extends StatelessWidget {
  const TextLoading({super.key, this.width = 60});
  final double width;

  @override
  Widget build(BuildContext context) {
    return Shimmered(
      child: RoundedContainer(
          width: width.w, height: 3.h, color: AppColors.white),
    );
  }
}

class ContainerLoading extends StatelessWidget {
  const ContainerLoading({super.key, this.width = 90, this.height = 10});
  final double width, height;
  @override
  Widget build(BuildContext context) {
    return Shimmered(
      child: RoundedContainer(
          width: width.w, height: height.w, color: AppColors.whiteColor),
    );
  }
}
*/
/*
class LoadingGridView extends StatelessWidget {
  const LoadingGridView({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return AlignedGridView.custom(
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      itemCount: 20,
      gridDelegate: const SliverSimpleGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2),
      itemBuilder: (_, index) {
        return Shimmered(child: child);
      },
    );
  }
}*/
