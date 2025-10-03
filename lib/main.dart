import 'package:flutter/material.dart';
import 'package:flutter_application_1/membership.dart';
import 'package:flutter_application_1/wishlist.dart';
import 'login.dart'; // 👈 make sure this file exists in lib/
import 'catalog_page.dart';

void main() {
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
      home: const CatalogPage(), // 👈 calls LoginPage from login.dart
    );
  }
}
