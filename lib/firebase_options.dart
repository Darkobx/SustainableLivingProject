// File generated/edited for Firebase configuration.
//
// ┌─────────────────────────────────────────────────────────────────────────┐
// │  HOW TO MAKE LOGIN/SIGNUP WORK                                           │
// │                                                                         │
// │  Option A (recommended) — let the FlutterFire CLI fill this in:         │
// │     1. npm i -g firebase-tools   &&   firebase login                    │
// │     2. dart pub global activate flutterfire_cli                         │
// │     3. flutterfire configure                                            │
// │        → this OVERWRITES this file with your real project values and    │
// │          adds the Android/iOS config automatically.                     │
// │     4. In the Firebase console, enable Authentication →                 │
// │        Sign-in method → Email/Password.                                  │
// │                                                                         │
// │  Option B — paste values manually from the Firebase console            │
// │     (Project settings → Your apps) replacing every "PASTE_..." below.   │
// │                                                                         │
// │  Until this is done the app runs in DEMO mode (auth is skipped).        │
// └─────────────────────────────────────────────────────────────────────────┘
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  /// True once the placeholder values below have been replaced with real ones.
  static bool get isConfigured => !currentPlatform.apiKey.contains('PASTE_');

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        return web;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'PASTE_WEB_API_KEY',
    appId: 'PASTE_WEB_APP_ID',
    messagingSenderId: 'PASTE_SENDER_ID',
    projectId: 'PASTE_PROJECT_ID',
    authDomain: 'PASTE_PROJECT_ID.firebaseapp.com',
    storageBucket: 'PASTE_PROJECT_ID.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBs79qf_SFz_Tpfs8DTw-MruWZsI_RkI1M',
    appId: '1:47601301346:android:8c1002d8032c5657f81e3b',
    messagingSenderId: '47601301346',
    projectId: 'slg-project-2026',
    storageBucket: 'slg-project-2026.firebasestorage.app',
  );
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDdxhiOzunFaWMzRf6HbbLwrUrZpX1D3sM',
    appId: '1:47601301346:ios:ed20b0a1236ed853f81e3b',
    messagingSenderId: '47601301346',
    projectId: 'slg-project-2026',
    storageBucket: 'slg-project-2026.firebasestorage.app',
    iosBundleId: 'com.sustainableliving.sustainableLivingGuide',
  );
}
