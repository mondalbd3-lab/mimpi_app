import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDkGJBCpTCw1nk61IsQmO-jutGokVetIJA',
    appId: '1:125897598990:web:011458265037d6da40f45f',
    messagingSenderId: '125897598990',
    projectId: 'mimpibd-apps',
    authDomain: 'mimpibd-apps.firebaseapp.com',
    storageBucket: 'mimpibd-apps.firebasestorage.app',
  );

  /// ✅ WEB: এখানে তোমার Firebase web config বসাবে

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAg3HuSsmlQsl5XiK0oBxtazxeThkR0C7c',
    appId: '1:125897598990:android:b724721d31f9727c40f45f',
    messagingSenderId: '125897598990',
    projectId: 'mimpibd-apps',
    storageBucket: 'mimpibd-apps.firebasestorage.app',
  );

  /// ✅ ANDROID: (চাইলে পরে বসাবে)

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDEKF10yTTdWdBvAqh17q61bukQ2gjZUIc',
    appId: '1:125897598990:ios:9ec5229ce3163c8840f45f',
    messagingSenderId: '125897598990',
    projectId: 'mimpibd-apps',
    storageBucket: 'mimpibd-apps.firebasestorage.app',
    iosBundleId: 'com.example.mimpiApp',
  );

  /// ✅ IOS: (চাইলে পরে বসাবে)

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDEKF10yTTdWdBvAqh17q61bukQ2gjZUIc',
    appId: '1:125897598990:ios:9ec5229ce3163c8840f45f',
    messagingSenderId: '125897598990',
    projectId: 'mimpibd-apps',
    storageBucket: 'mimpibd-apps.firebasestorage.app',
    iosBundleId: 'com.example.mimpiApp',
  );

  /// Optional platforms (না লাগলে dummy রেখেও চলবে, কিন্তু call হবে না যদি তুমি run না করো)

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDkGJBCpTCw1nk61IsQmO-jutGokVetIJA',
    appId: '1:125897598990:web:8ece2bcab1388ede40f45f',
    messagingSenderId: '125897598990',
    projectId: 'mimpibd-apps',
    authDomain: 'mimpibd-apps.firebaseapp.com',
    storageBucket: 'mimpibd-apps.firebasestorage.app',
  );

}