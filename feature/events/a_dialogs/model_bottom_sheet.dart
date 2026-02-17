 
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';

void myShowModelBottomSheet(BuildContext context,
    {Widget? child, Color? background, VoidCallback? onFinish}) {
  showModalBottomSheet(
    enableDrag: true,
    useSafeArea: true,
    useRootNavigator: true,
    context: context,
    constraints:
        BoxConstraints(maxHeight: MediaQuery.of(context).size.height - 200.h),
    backgroundColor: background ?? Colors.transparent,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(44.r), topRight: Radius.circular(44.r))),
    isScrollControlled: true,
    builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: child ?? SizedBox()),
  ).then(
    (value) {
      onFinish?.call();
      FocusManager.instance.primaryFocus!.unfocus();
    },
  );
}
