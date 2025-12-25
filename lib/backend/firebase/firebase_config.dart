import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBV6aLLTio9i3klOpOPi-v_vSGRE-lo_aU",
            authDomain: "edu-nova-8n2dd8.firebaseapp.com",
            projectId: "edu-nova-8n2dd8",
            storageBucket: "edu-nova-8n2dd8.firebasestorage.app",
            messagingSenderId: "773197245650",
            appId: "1:773197245650:web:752f153c6dbdfac5d1910b"));
  } else {
    await Firebase.initializeApp();
  }
}
