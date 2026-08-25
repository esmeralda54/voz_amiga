import 'package:flutter/material.dart';
import 'radio_screen.dart';
import 'registro_screen.dart';

class UsuarioLoginScreen extends StatefulWidget {
  const UsuarioLoginScreen({super.key});

  @override
  State<UsuarioLoginScreen> createState() =>
      _UsuarioLoginScreenState();
}

class _UsuarioLoginScreenState
    extends State<UsuarioLoginScreen> {
  final usuarioController = TextEditingController();
  final passwordController = TextEditingController();

  bool ocultarPassword = true;

  void ingresar() {
    if (usuarioController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Ingrese usuario y contraseña"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // AQUÍ DESPUÉS CONECTAREMOS CON MYSQL
    // para comprobar usuario y contraseña.

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const RadioScreen(),
      ),
    );
  }

  @override
  void dispose() {
    usuarioController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ingresar"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 35),

            const Icon(
              Icons.account_circle,
              size: 90,
              color: morado,
            ),

            const SizedBox(height: 20),

            const Text(
              "Bienvenida a Tu Voz Amiga",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Ingresa con tu usuario y contraseña",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: usuarioController,
              decoration: InputDecoration(
                labelText: "Usuario",
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: passwordController,
              obscureText: ocultarPassword,
              decoration: InputDecoration(
                labelText: "Contraseña",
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

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: ingresar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: morado,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "INGRESAR",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegistroScreen(),
                  ),
                );
              },
              child: const Text(
                "¿No tienes una cuenta? Regístrate",
              ),
            ),
          ],
        ),
      ),
    );
  }
}