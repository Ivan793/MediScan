import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:medi_scan/controllers/auth_controller.dart';
import 'package:medi_scan/ui/auth/register_page.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final AuthController ac = Get.find();

  final TextEditingController txtEmail = TextEditingController();
  final TextEditingController txtPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset('assets/images/logo.png', height: 150),
              const SizedBox(height: 20),
              const Text(
                'MediScam AI',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: txtEmail,
                        decoration: const InputDecoration(
                            labelText: 'Email', border: OutlineInputBorder()),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: txtPassword,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Contraseña',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            bool succes = await ac.Login(
                                txtEmail.text, txtPassword.text);
                            if (succes) {
                              Get.snackbar(
                                  "Bienvenido", "Has iniciado sesión");
                            } else {
                              Get.snackbar(
                                "Error",
                                "Credenciales Incorrectas",
                                backgroundColor: Colors.red,
                                colorText: Colors.white,
                              );
                            }
                          },
                          child: const Text(
                            "Sing In",
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () => Get.to(RegisterPage()),
                        child: const Text(
                            "¿Aún no tienes cuenta? registrate"),
                      ),
                      const SizedBox(height: 15),
                      TextButton(
                        onPressed: () async {
                          if (txtEmail.text.isNotEmpty) {
                            await ac.ResetPassword(txtEmail.text);
                            Get.snackbar("Correo enviado",
                                "Revisa tu email para restablecer la contraseña");
                          } else {
                            Get.snackbar(
                                "Error", "Ingresa tu correo primero",
                                backgroundColor: Colors.red,
                                colorText: Colors.white);
                          }
                        },
                        child: const Text(
                          "¿Olvidaste tu contraseña?",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
