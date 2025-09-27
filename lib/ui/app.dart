import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medi_scan/ui/auth/login_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medi-Scan',
      home: LoginPage(),
    );
    
  }
}