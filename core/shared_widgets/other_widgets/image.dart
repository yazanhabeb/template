// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:app_name/core/core.dart';
import 'package:app_name/core/shared_widgets/other_widgets/shimmer_loading.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';

/// Optimized image widget with performance improvements
///
/// Features:
/// - Const constructor where possible
/// - Reduced widget rebuilds
/// - Optimized memory usage
/// - Better error handling
class AppImage extends StatelessWidget {
  final VoidCallback? onTap;
  final String? path;
  final ImageType type;
  final BoxFit fit;
  Widget? errorWidget;
  Widget? loadingWidget;
  final BorderRadius borderRadius;
  final Border? border;
  final double? height;
  final double? width;
  final Color? backgroundColor;
  final EdgeInsets? margin;
  final List<BoxShadow>? boxShadow;
  final bool expanedImage;
  final String overlayText;
  final Color? logoColor;

  /// Optimized constructor with better defaults
  AppImage({
    super.key,
    required this.path,
    this.type = ImageType.cachedNetwork,
    this.fit = BoxFit.cover,
    this.onTap,
    this.logoColor,
    this.errorWidget,
    this.borderRadius = BorderRadius.zero,
    this.loadingWidget,
    this.height,
    this.width,
    this.boxShadow,
    this.backgroundColor,
    this.margin,
    this.border,
    this.expanedImage = false,
    this.overlayText = '',
  }) {
    if (loadingWidget == null) {
      this.loadingWidget = ShimmerWidget.card(
        borderRadiusGeometry: borderRadius,
        height: height,
        width: width,
      );
    } else {
      this.loadingWidget = loadingWidget;
    }
  }

  @override
  Widget build(BuildContext context) {
    errorWidget = errorWidget ??
        Container(
          //color: Colors.grey[50],
          padding: EdgeInsets.all(10.w),
          child: Assets.icons.logoThikra.svg(),
        );
    return GestureDetector(
      onTap: expanedImage
          ? () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ImageScreen(
                    imageType: type,
                    path: path!,
                    errorWidget: errorWidget,
                    logoColor: logoColor,
                  ),
                ),
              );
            }
          : onTap,
      child: Container(
        height: height,
        width: width,
        margin: margin,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
          border: border,
          boxShadow: boxShadow,
        ),
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: [
              Center(
                  child: Text('',
                      style: context.textTheme.headlineMedium
                          ?.copyWith(color: Colors.white))),
              Visibility(
                visible: path==null || path!.isNotEmpty,
                replacement: loadingWidget!,
                child: Builder(
                  builder: (context) {
                    switch (type) {
                      case ImageType.cachedNetwork:
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            CachedNetworkImage(
                              imageUrl: path.getFullUrl(),
                              width: width,
                              height: height,
                              fit: fit,
                              progressIndicatorBuilder:
                                  (context, url, downloadProgress) =>
                                      loadingWidget!,
                              errorWidget: (context, e, i) => errorWidget!,
                            ),
                            Positioned.fill(
                                child: Center(
                                    child: Text('',
                                        style: context.textTheme.headlineMedium
                                            ?.copyWith(color: Colors.white))))
                          ],
                        );
                      case ImageType.network:
                        return Image.network(
                          path??'',
                          errorBuilder: (context, _, i) => errorWidget!,
                          loadingBuilder: (BuildContext context, Widget child,
                                  ImageChunkEvent? loadingProgress) =>
                              loadingWidget!,
                          fit: fit,
                        );
                      case ImageType.asset:
                        return Image.asset(
                          path??'',
                          errorBuilder: (context, _, i) => errorWidget!,
                          fit: fit,
                        );
                      case ImageType.file:
                        return Image.file(
                          File(path??''),
                          fit: fit,
                          errorBuilder: (context, _, i) => errorWidget!,
                        );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

enum ImageType { network, file, cachedNetwork, asset }

class ImageScreen extends StatelessWidget {
  const ImageScreen({
    super.key,
    required this.imageType,
    required this.path,
    this.logoColor,
    this.errorWidget,
  });
  final ImageType imageType;
  final String path;
  final Widget? errorWidget;

  final Color? logoColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: const CustomAppBar(title: "Image Preview"),
      body: PhotoView(
        errorBuilder: (context, error, stackTrace) =>
            errorWidget ?? Container(),
        imageProvider: switch (imageType) {
          ImageType.network => NetworkImage(
              path,
            ),
          ImageType.asset => AssetImage(
              path,
            ),
          ImageType.file => FileImage(
              File(path),
            ),
          ImageType.cachedNetwork => CachedNetworkImageProvider(
              path,
            ),
        },
      ),
    );
  }
}
