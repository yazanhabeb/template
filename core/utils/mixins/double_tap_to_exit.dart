/*
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

mixin class DoubleTapToExit {
  RxBool canPop = false.obs;
  DateTime? currentBackPressTime;
  int requiredSeconds = 2;
  void onPopInvoked(bool didPop) {
    DateTime now = DateTime.now();
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) >
            Duration(seconds: requiredSeconds)) {
      currentBackPressTime = now;
      Fluttertoast.showToast(msg: "Double back to exit".tr);
      Future.delayed(
        Duration(seconds: requiredSeconds),
        () {
          canPop(false);
          Fluttertoast.cancel();
        },
      );
      canPop(true);
    }
  }
}
*/