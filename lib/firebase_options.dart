import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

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
    apiKey: 'AIzaSyC_FpePprHUQQatdjz6B0dw-ih3r0qNnjk',
    appId: '1:97969583629:web:b083bc08fdb55906828744',
    messagingSenderId: '97969583629',
    projectId: 'todo-flutter-app-c2ca2',
    authDomain: 'todo-flutter-app-c2ca2.firebaseapp.com',
    storageBucket: 'todo-flutter-app-c2ca2.firebasestorage.app',
    databaseURL: 'https://todo-flutter-app-c2ca2-default-rtdb.firebaseio.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC_FpePprHUQQatdjz6B0dw-ih3r0qNnjk',
    appId: '1:97969583629:android:16cb53d134ec9093828744',
    messagingSenderId: '97969583629',
    projectId: 'todo-flutter-app-c2ca2',
    storageBucket: 'todo-flutter-app-c2ca2.firebasestorage.app',
    databaseURL: 'https://todo-flutter-app-c2ca2-default-rtdb.firebaseio.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC_FpePprHUQQatdjz6B0dw-ih3r0qNnjk',
    appId: '1:97969583629:ios:1e054ab15efa3461828744',
    messagingSenderId: '97969583629',
    projectId: 'todo-flutter-app-c2ca2',
    storageBucket: 'todo-flutter-app-c2ca2.firebasestorage.app',
    databaseURL: 'https://todo-flutter-app-c2ca2-default-rtdb.firebaseio.com',
    iosBundleId: 'com.example.to_doapk',
    androidClientId: '',
    iosClientId: '',
    trackingId: '',
  );

  static const FirebaseOptions macos = ios;

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyC_FpePprHUQQatdjz6B0dw-ih3r0qNnjk',
    appId: '1:97969583629:web:b083bc08fdb55906828744',
    messagingSenderId: '97969583629',
    projectId: 'todo-flutter-app-c2ca2',
    storageBucket: 'todo-flutter-app-c2ca2.firebasestorage.app',
    databaseURL: 'https://todo-flutter-app-c2ca2-default-rtdb.firebaseio.com',
  );
}