// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// import '../../controllers/data_controller.dart';

// mixin class VersionChecker {
//   // DataController dataController = Get.find();

//   Future checkVersion({VoidCallback? onSuccess}) async {
//     // PackageInfo packageInfo = await PackageInfo.fromPlatform();
//     // String version = packageInfo.version;
//     // final response = await dataController.getData(url: "version");
//     // if (response.status) {
//     //   pr("version $version");

//     //   pr(response.data);
//     onSuccess?.call();
//     // } else {
//     //   await Get.dialog(PopScope(
//     //     canPop: false,
//     //     child: Material(
//     //       color: Colors.transparent,
//     //       child: Container(
//     //         decoration: BoxDecoration(
//     //           borderRadius: BorderRadius.circular(20),
//     //           color: AppColors.whiteColor,
//     //         ),
//     //         margin: EdgeInsets.symmetric(vertical: 28.h, horizontal: 10.w),
//     //         width: 100.w,
//     //         height: 100.h,
//     //         child: Column(
//     //           mainAxisSize: MainAxisSize.min,
//     //           children: [
//     //             4.sizedH,
//     //             Text(
//     //               "Alert".tr,
//     //               style: largeText.copyWith(
//     //                   fontWeight: FontWeight.w700, fontSize: 20),
//     //             ),
//     //             2.sizedH,
//     //             Text(
//     //               "A new version of the app is available on store , please update it to continue"
//     //                   .tr,
//     //               maxLines: 6,
//     //               textAlign: TextAlign.center,
//     //               style: mediumText.copyWith(
//     //                   fontWeight: FontWeight.w400, fontSize: 16),
//     //             ).paddingAll(30),
//     //             const Spacer(),
//     //             SizedBox(
//     //                 width: 50.w,
//     //                 child: AppButton(text: "Update".tr, onTap: () {})),
//     //             const Spacer(),
//     //           ],
//     //         ),
//     //       ),
//     //     ),
//     //   ));
//     // }
//   }
// }
