//ignore_for_file: unused_import,
//ignore: deprecated_member_use,
import 'package:flutter/material.dart';
import 'package:training/Screens/splashscreen.dart';
import 'package:training/Screens/registrationpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RegistrationPortal',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
    );
  }
}
