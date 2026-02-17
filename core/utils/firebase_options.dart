// import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
// import 'package:flutter/foundation.dart'
//     show defaultTargetPlatform, kIsWeb, TargetPlatform;

// /// Default [FirebaseOptions] for use with your Firebase apps.

// class DefaultFirebaseOptions {
//   static FirebaseOptions get currentPlatform {
//     if (kIsWeb) {
//       throw UnsupportedError(
//         'DefaultFirebaseOptions are not supported for this platform.',
//       );
//     }
//     switch (defaultTargetPlatform) {
//       case TargetPlatform.android:
//         return android;
//       case TargetPlatform.iOS:
//         return ios;

//       case TargetPlatform.linux:
//         throw UnsupportedError(
//           'DefaultFirebaseOptions have not been configured for linux - '
//           'you can reconfigure this by running the FlutterFire CLI again.',
//         );
//       default:
//         throw UnsupportedError(
//           'DefaultFirebaseOptions are not supported for this platform.',
//         );
//     }
//   }

//   static const FirebaseOptions android = FirebaseOptions(
//     apiKey: 'AIzaSyCnsG-g0xDg7VxQsSAbge5abp5ekOdSoyA',
//     appId: '1:556798045899:android:b071c2a34a66e6a91bf54e',
//     messagingSenderId: '556798045899',
//     projectId: 'souqcom-54fc7',
//     storageBucket: 'souqcom-54fc7.appspot.com',
//   );

//   static const FirebaseOptions ios = const FirebaseOptions(
//     apiKey: "AIzaSyAeivi5l5CMcG2PLU3nyqIWCPBbIV4CW5g",
//     appId: "1:556798045899:android:b071c2a34a66e6a91bf54e",
//     messagingSenderId: "556798045899",
//     projectId: "souqcom-54fc7",
//     storageBucket: 'souqcom-54fc7.appspot.com',
//   );
// }
