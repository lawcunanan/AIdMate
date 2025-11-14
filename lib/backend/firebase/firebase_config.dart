import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCi5NfajoPMjZJK7y74KU1EJeDB6mkWvQ4",
            authDomain: "a-i-dmate-c703di.firebaseapp.com",
            projectId: "a-i-dmate-c703di",
            storageBucket: "a-i-dmate-c703di.firebasestorage.app",
            messagingSenderId: "421401221936",
            appId: "1:421401221936:web:7424541ae46c86791146f5"));
  } else {
    await Firebase.initializeApp();
  }
}
