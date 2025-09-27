import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medi_scan/controllers/auth_controller.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final AuthController ac = Get.find();

  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Registro")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: txtEmail,
              decoration: const InputDecoration(labelText: "Correo"),
            ),
            TextField(
              controller: txtPassword,
              decoration: const InputDecoration(labelText: "Contraseña"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                try {
                  await ac.Register(txtEmail.text, txtPassword.text);
                  Get.back();
                  Get.snackbar("Registro Exitoso", "Ahora puedes iniciar sesión");
                } catch (e) {
                  Get.snackbar("Error", e.toString(),
                      backgroundColor: Colors.red, colorText: Colors.white);
                }
              },
              child: const Text("registrar"),
            )
          ],
        ),
      ),
    );
  }
}
