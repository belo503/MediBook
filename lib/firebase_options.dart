import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      default:
        return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA-_PG25_Pyxi79C8dQxVwSVPQWvpNVFkI',
    appId: '1:760625708939:web:medibook',
    messagingSenderId: '760625708939',
    projectId: 'medibook-35700',
    authDomain: 'medibook-35700.firebaseapp.com',
    storageBucket: 'medibook-35700.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA-_PG25_Pyxi79C8dQxVwSVPQWvpNVFkI',
    appId: '1:760625708939:android:9f4a493a8b6dc591d2b98e',
    messagingSenderId: '760625708939',
    projectId: 'medibook-35700',
    storageBucket: 'medibook-35700.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyA-_PG25_Pyxi79C8dQxVwSVPQWvpNVFkI',
    appId: '1:760625708939:ios:medibook',
    messagingSenderId: '760625708939',
    projectId: 'medibook-35700',
    storageBucket: 'medibook-35700.firebasestorage.app',
  );
}
