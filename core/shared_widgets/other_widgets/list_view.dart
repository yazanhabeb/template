import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
 import 'package:skeletonizer/skeletonizer.dart';

class CustomListView extends StatelessWidget {
  final int? itemCount;
  const CustomListView(
      {super.key,
      this.onRefresh,
      this.itemCount = 5,
      this.scrollDirection,
      required this.itemBuilder,
      this.padding,
      this.shrinkWrap = false,
      this.separatorBuilder,
      this.clipBehavior,
      this.controller,
      this.physics});
  final RefreshCallback? onRefresh;
  final NullableIndexedWidgetBuilder itemBuilder;
  final Axis? scrollDirection;
  final EdgeInsets? padding;
  final bool shrinkWrap;
  final IndexedWidgetBuilder? separatorBuilder;
  final Clip? clipBehavior;
  final ScrollController? controller;
  final ScrollPhysics? physics;
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await onRefresh?.call();
        // ignore: void_checks
        return Future.value(true);
      },
      child: ListView.separated(
          padding: padding ?? EdgeInsets.symmetric(
              horizontal: (scrollDirection ?? Axis.vertical) == Axis.vertical
                  ? 0
                  : 15.w),
          separatorBuilder: separatorBuilder ?? (context, index) =>
              (scrollDirection ?? Axis.vertical) == Axis.vertical
                  ? SizedBox(
                      height: 15.h,
                    )
                  : SizedBox(
                      width: 10.w,
                    ),
          scrollDirection: scrollDirection ?? Axis.vertical,
          shrinkWrap: shrinkWrap,
          clipBehavior: clipBehavior ?? Clip.hardEdge,
          controller: controller,
          physics: physics,
          key: const PageStorageKey('pageKey'),
          itemCount: itemCount!,
          itemBuilder: itemBuilder),
    );
  }
}

class ApplyProviderListWidget extends ConsumerWidget {
  const ApplyProviderListWidget(
      {super.key,
      required this.itemBuilder,
      this.onScrollEnd,
      this.supportEmpty = true,
      this.scrollDirection,
      this.retryCallback,
      this.emptyWidget,
      this.getLoaderModel,
      this.onRefresh,
      required this.asyncValue,
      this.padding,
      this.shrinkWrap = false,
      this.separatorBuilder,
      this.clipBehavior,
      this.controller,
      this.physics});
  final VoidCallback? onScrollEnd;
  final Axis? scrollDirection;
  final bool supportEmpty;
  final dynamic Function()? getLoaderModel;
  final Widget? emptyWidget;
  final VoidCallback? retryCallback;
  final RefreshCallback? onRefresh;
  final AsyncValue asyncValue;
  final Widget? Function(BuildContext context, int index, dynamic model)
      itemBuilder;
  final EdgeInsets? padding;
  final bool shrinkWrap;
  final IndexedWidgetBuilder? separatorBuilder;
  final Clip? clipBehavior;
  final ScrollController? controller;
  final ScrollPhysics? physics;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return asyncValue.whenPlus(
      data: (data, hasError) {
        final endItem = data.hasMore && !hasError
            ? BottomWidget(onScrollEnd: () => onScrollEnd)
            : data.hasMore && hasError
                ? ErrorPagingWidget(retryCallback: () => retryCallback)
                : null;
        if (supportEmpty && data.items.length == 0) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: emptyWidget ?? const EmptyWidget()),
            ],
          );
        }

        return CustomListView(
            scrollDirection: scrollDirection,
            onRefresh: onRefresh,
            itemCount: data.items.length + (endItem != null ? 1 : 0),
            padding: padding,
            shrinkWrap: shrinkWrap,
            separatorBuilder: separatorBuilder,
            clipBehavior: clipBehavior,
            controller: controller,
            physics: physics,
            itemBuilder: (context, index) {
              if (endItem != null && index == data.items.length) {
                return endItem;
              }
              return itemBuilder.call(context, index, data.items[index]);
            });
      },
      loading: () => Skeletonizer(
          enabled: true,
          effect: PulseEffect(),
          child: CustomListView(
              scrollDirection: scrollDirection,
              itemCount: 10,
              padding: padding,
              shrinkWrap: shrinkWrap,
              separatorBuilder: separatorBuilder,
              clipBehavior: clipBehavior,
              controller: controller,
              physics: physics,
              itemBuilder: (context, index) {
                return itemBuilder.call(context, index, getLoaderModel?.call());
              })),
      error: (e, st) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: retryCallback,
              icon: const Icon(Icons.refresh),
            ),
            Text(e.toString()),
          ],
        ),
      ),
      skipErrorOnHasValue: true,
    );
  }
}

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Assets.lotties.emptyBox.lottie();
  }
}
