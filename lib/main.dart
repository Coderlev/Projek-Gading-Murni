import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/home.dart';
import 'firebase_options.dart';
import 'package:flutter_application_1/membership.dart';
import 'package:flutter_application_1/wishlist.dart';
import 'login.dart';
import 'catalog_page.dart';
import 'services/firestore_service.dart'; // 👈 add this import
import 'forgot_password_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  print('🔥 Firebase Initialized Successfully');

  // 👇 Run this ONCE to upload your Trodat products
  final firestoreService = FirestoreService();
  // await firestoreService.seedProducts(); // <-- add this line

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Login/Register Demo',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const LoginPage());
  }
}
