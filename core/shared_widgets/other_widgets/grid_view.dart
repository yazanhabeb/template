import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:skeletonizer/skeletonizer.dart';

class CustomGridView extends StatelessWidget {
  final int? itemCount;
  final SliverGridDelegate? gridDelegate;
  const CustomGridView(
      {super.key,
      this.onRefresh,
      this.shrinkWrap,
      this.gridDelegate,
      this.itemCount = 5,
      this.physics,
      required this.itemBuilder});
  final RefreshCallback? onRefresh;
  final NullableIndexedWidgetBuilder itemBuilder;
  final ScrollPhysics? physics;
  final bool? shrinkWrap;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        onRefresh?.call();
        // ignore: void_checks
        return Future.value(true);
      },
      child: GridView.builder(
          shrinkWrap: shrinkWrap ?? false,
          physics: physics,
          gridDelegate: gridDelegate ??
              SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 3.w,
                  mainAxisSpacing: 3.w,
                  crossAxisCount: 3,
                  childAspectRatio: 0.75),
          key: const PageStorageKey('pageKey'),
          itemCount: itemCount,
          itemBuilder: itemBuilder),
    );
  }
}

class ApplyProviderWidget extends ConsumerWidget {
  final ScrollPhysics? physics;
  final bool? shrinkWrap;
  final SliverGridDelegate? gridDelegate;
  final dynamic Function()? getLoaderModel;

  const ApplyProviderWidget(
      {super.key,
      required this.itemBuilder,
      this.onScrollEnd,
      this.retryCallback,
      this.shrinkWrap,
      this.gridDelegate,
      this.physics,
      this.getLoaderModel,
      this.onRefresh,
      required this.asyncValue});
  final VoidCallback? onScrollEnd;
  final VoidCallback? retryCallback;
  final RefreshCallback? onRefresh;
  final AsyncValue asyncValue;
  final Widget? Function(BuildContext context, int index, dynamic model)
      itemBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return asyncValue.whenPlus(
      data: (data, hasError) {
        final endItem = data.hasMore && !hasError
            ? BottomWidget(onScrollEnd: () => onScrollEnd)
            : data.hasMore && hasError
                ? ErrorPagingWidget(retryCallback: () => retryCallback)
                : null;

        if (data.items.length == 0) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(child: const EmptyWidget()),
            ],
          );
        }

        return CustomGridView(
            shrinkWrap: shrinkWrap,
            gridDelegate: gridDelegate,
            physics: physics,
            onRefresh: onRefresh,
            itemCount: data.items.length + (endItem != null ? 1 : 0),
            itemBuilder: (context, index) {
              if (endItem != null && index == data.items.length) {
                return endItem;
              }
              return itemBuilder.call(context, index, data.items[index]);
            });
      },
      loading: () => Skeletonizer(
          enabled: true,
          child: CustomGridView(
              gridDelegate: gridDelegate,
              itemCount: 10,
              shrinkWrap: shrinkWrap,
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

class ApplyProviderDataWidget extends ConsumerWidget {
  const ApplyProviderDataWidget(
      {super.key,
      required this.itemBuilder,
      this.onScrollEnd,
      this.getList = false,
      this.retryCallback,
      this.errorText,
      this.expanded = false,
      this.onRefresh,
      this.getLoaderModel,
      required this.asyncValue});
  final VoidCallback? onScrollEnd;
  final VoidCallback? retryCallback;
  final RefreshCallback? onRefresh;
  final AsyncValue asyncValue;
  final Widget? Function(BuildContext context, dynamic model) itemBuilder;
  final bool getList;
  final dynamic Function()? getLoaderModel;
  final String? errorText;
  final bool expanded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return asyncValue.whenPlus(
      data: (data, hasError) {
        return Column(
          children: [
            expanded ? Expanded(child: buildBody(data)) : buildBody(data),
            (errorText?.isNotEmpty ?? false)
                ? Padding(
                    padding: EdgeInsets.only(top: 4.h),
                    child: ErrorText(
                      errorText: errorText,
                    ),
                  )
                : const SizedBox()
          ],
        );
      },
      loading: () => Skeletonizer(
          enabled: true,
          child: CustomDataView(itemBuilder: (context, index) {
            return itemBuilder.call(context, getLoaderModel?.call());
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

  CustomDataView buildBody(data) {
    return CustomDataView(
        onRefresh: onRefresh,
        itemBuilder: (context, index) {
          try {
            if (getList) {
              return itemBuilder.call(context, data.items);
            } else {
              return itemBuilder.call(context, data.items[0]);
            }
          } catch (e) {
            return itemBuilder.call(context, data);
          }
        });
  }
}

class CustomDataView extends StatelessWidget {
  const CustomDataView({super.key, this.onRefresh, required this.itemBuilder});
  final RefreshCallback? onRefresh;
  final NullableIndexedWidgetBuilder itemBuilder;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () {
        onRefresh?.call();
        // ignore: void_checks
        return Future.value(true);
      },
      child: SizedBox(
        child: itemBuilder.call(context, 0),
      ),
    );
  }
}
