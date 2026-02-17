// import 'package:app_links/app_links.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:mausder/core/utils/print.dart';

// import '../../routes.dart';

// final appLinks = AppLinks();

// mixin class AppDeepLink {
//   void checkDeepLink(VoidCallback landing) async {
//     Uri? uri = await appLinks.getInitialLink();
//     if (uri == null) return landing();
//     _checkUri(uri);
//     pr('DeeeeeeeP LiiiiiiinK #: (uri : ${uri.path} )  ,  (query params : ${uri.queryParameters})');

//     appLinks.uriLinkStream.listen((uri) async {
//       pr('Background DeeeeeeeP LiiiiiiinK #: (uri : ${uri.path} )  ,  (query params : ${uri.queryParameters})');
//       _checkUri(uri);
//     });
//   }

//   void _gotToPage(Uri uri, Pages page) {
//     if (Get.currentRoute.contains(page.name)) return;
//     Nav.offAll(Pages.navBar);
//     Nav.to(page,
//         arguments: int.tryParse(uri.queryParameters['id'].toString()) ?? 0);
//   }

//   void _checkUri(Uri uri) {
//     if (uri.path.contains('franchise')) _gotToPage(uri, Pages.franchiseDetail);
//     if (uri.path.contains('suppliers')) _gotToPage(uri, Pages.companyProfile);
//     if (uri.path.contains('offers')) _gotToPage(uri, Pages.offerDetailsPage);
//     if (uri.path.contains('orders')) _gotToPage(uri, Pages.orderDetails);
//     if (uri.path.contains('plas')) _gotToPage(uri, Pages.pla);
//   }
// }




// //* NOTE:
// /**
//   //? INSIDE AndroidManifest.xml --> in activity 
//               <!-- App Links -->
//             <intent-filter android:autoVerify="true">
//                 <action android:name="android.intent.action.VIEW" />
//                 <category android:name="android.intent.category.DEFAULT" />
//                 <category android:name="android.intent.category.BROWSABLE" />
//                 <data android:scheme="https" />
//                 <data android:host="mausdar.com" />
//             </intent-filter>
//             <!-- End App Link -->



//          <meta-data
//              android:name="flutter_deeplinking_enabled"
//              android:value="true" />


// //? INSIDE Info.plist add this
//           <!-- Deep link  -->
// 		<key>CFBundleURLTypes</key>
// 	      <array>
// 	        <dict>
// 	          <key>CFBundleURLSchemes</key>
// 				<array>
// 					<string>mausdar.com</string>
// 				</array>
// 			 <key>CFBundleURLName</key>
// 				<string>com.ixcoders.mausder</string>
// 			</dict>
// 		  </array>


//       <key>FlutterDeepLinkingEnabled</key>
// <true/>
// 		<!-- End Deep Link -->  
//  */


// //https://yourdomain.com/.well-known/assetlinks.json
// //https://yourdomain.com/.well-known/apple-app-site-association
