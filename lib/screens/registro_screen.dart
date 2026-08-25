import 'package:flutter/material.dart';
import 'registrar_contacto_screen.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final nombreController = TextEditingController();
  final ciController = TextEditingController();
  final telefonoController = TextEditingController();
  final correoController = TextEditingController();

  final usuarioController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmarPasswordController = TextEditingController();

  bool ocultarPassword = true;
  bool ocultarConfirmacion = true;

  void continuar() {
    if (nombreController.text.trim().isEmpty ||
        ciController.text.trim().isEmpty ||
        telefonoController.text.trim().isEmpty) {
      mostrarMensaje("Complete los datos obligatorios");
      return;
    }

    if (usuarioController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmarPasswordController.text.isEmpty) {
      mostrarMensaje("Complete usuario y contraseña");
      return;
    }

    if (passwordController.text !=
        confirmarPasswordController.text) {
      mostrarMensaje("Las contraseñas no coinciden");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RegistrarContactoScreen(
          nombreUsuario: nombreController.text.trim(),
          ci: ciController.text.trim(),
          telefono: telefonoController.text.trim(),
          correo: correoController.text.trim(),
          usuario: usuarioController.text.trim(),
          password: passwordController.text,
        ),
      ),
    );
  }

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  void dispose() {
    nombreController.dispose();
    ciController.dispose();
    telefonoController.dispose();
    correoController.dispose();
    usuarioController.dispose();
    passwordController.dispose();
    confirmarPasswordController.dispose();
    super.dispose();
  }

  Widget campo({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Registro de usuaria"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Crear cuenta",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Datos personales",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: morado,
              ),
            ),

            const SizedBox(height: 15),

            campo(
              controller: nombreController,
              label: "Nombre completo *",
              icon: Icons.person,
            ),

            const SizedBox(height: 15),

            campo(
              controller: ciController,
              label: "Carnet de identidad *",
              icon: Icons.badge,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 15),

            campo(
              controller: telefonoController,
              label: "Teléfono *",
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 15),

            campo(
              controller: correoController,
              label: "Correo electrónico",
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 30),

            const Text(
              "Datos de acceso",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: morado,
              ),
            ),

            const SizedBox(height: 15),

            campo(
              controller: usuarioController,
              label: "Usuario *",
              icon: Icons.account_circle,
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: ocultarPassword,
              decoration: InputDecoration(
                labelText: "Contraseña *",
                prefixIcon: const Icon(Icons.lock),
                suffixIcon: IconButton(
                  icon: Icon(
                    ocultarPassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      ocultarPassword = !ocultarPassword;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: confirmarPasswordController,
              obscureText: ocultarConfirmacion,
              decoration: InputDecoration(
                labelText: "Confirmar contraseña *",
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(
                    ocultarConfirmacion
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      ocultarConfirmacion = !ocultarConfirmacion;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: continuar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: morado,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "CONTINUAR",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}