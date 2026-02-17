// import 'package:get/get.dart';

// import '../constants/role.dart';
// import '../controllers/app_controller.dart';
// import '../routes.dart';
// import '../widgets/dialog_helper.dart';

// abstract class RoleMiddleware {
//   static bool get guestForbidden {
//     AppController appController = Get.find();
//     if (appController.role == Role.guest) {
//       DialogHelper.showAuthDialog(
//           title: 'Not Registered'.tr,
//           titleActionFirst: 'Login'.tr,
//           titleActionSecond: 'back'.tr,
//           description: '',
//           onTapActionFirst: ()async{
//             Nav.offAll(Pages.mainAuth);
//           },
//           onTapActionSecond: ()async{
//             Get.back();
//           }
//       );
//       return true;
//     }
//     return false;
//   }
// }
