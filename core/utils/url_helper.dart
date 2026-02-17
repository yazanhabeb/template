// import 'package:mausder/core/utils/print.dart';
// import 'package:url_launcher/url_launcher.dart';

// abstract class UrlLauncherHelper {
//   static launch(String url) async {
//     try {
//       await launchUrl(Uri.parse(url));
//     } catch (e) {
//       pr("ERROR WHEN LAUNCHING :$e");
//     }
//   }

//   static launchPhone(String phone) async {
//     canLaunchUrl(Uri(scheme: 'tel', path: phone)).then((bool result) async {
//       final Uri launchUri = Uri(
//         scheme: 'tel',
//         path: phone,
//       );
//       await launchUrl(launchUri);
//     }).onError((error, stackTrace) {
//       pr(error);
//     });
//   }
// }
