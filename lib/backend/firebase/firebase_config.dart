import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDsGIz8RDxBDG5lvB3VOMlpWogbnElWClM",
            authDomain: "ttg-club.firebaseapp.com",
            projectId: "ttg-club",
            storageBucket: "ttg-club.firebasestorage.app",
            messagingSenderId: "516433314536",
            appId: "1:516433314536:web:053b0dd2addd682fa9ff5d",
            measurementId: "G-5Z98132EB8"));
  } else {
    await Firebase.initializeApp();
  }
}
