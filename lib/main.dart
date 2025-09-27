import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:medi_scan/controllers/auth_controller.dart';
import 'package:medi_scan/ui/app.dart';
import 'firebase_options.dart'; // <-- Importa las opciones generadas

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // <-- Usa las opciones
  );
  Get.put(AuthController());
  runApp(const MyApp());
}
