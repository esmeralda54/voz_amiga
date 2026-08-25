import 'package:flutter/material.dart';
import 'usuario_login_screen.dart';

class RegistrarContactoScreen extends StatefulWidget {
  final String nombreUsuario;
  final String ci;
  final String telefono;
  final String correo;
  final String usuario;
  final String password;

  const RegistrarContactoScreen({
    super.key,
    required this.nombreUsuario,
    required this.ci,
    required this.telefono,
    required this.correo,
    required this.usuario,
    required this.password,
  });

  @override
  State<RegistrarContactoScreen> createState() =>
      _RegistrarContactoScreenState();
}

class _RegistrarContactoScreenState
    extends State<RegistrarContactoScreen> {
  final nombre1Controller = TextEditingController();
  final telefono1Controller = TextEditingController();
  final parentesco1Controller = TextEditingController();

  final nombre2Controller = TextEditingController();
  final telefono2Controller = TextEditingController();
  final parentesco2Controller = TextEditingController();

  final nombre3Controller = TextEditingController();
  final telefono3Controller = TextEditingController();
  final parentesco3Controller = TextEditingController();

  final nombre4Controller = TextEditingController();
  final telefono4Controller = TextEditingController();
  final parentesco4Controller = TextEditingController();

  void registrar() {
    // CONTACTO 1
    if (nombre1Controller.text.trim().isEmpty ||
        telefono1Controller.text.trim().isEmpty ||
        parentesco1Controller.text.trim().isEmpty) {
      mostrarMensaje("Complete el contacto 1");
      return;
    }

    // CONTACTO 2
    if (nombre2Controller.text.trim().isEmpty ||
        telefono2Controller.text.trim().isEmpty ||
        parentesco2Controller.text.trim().isEmpty) {
      mostrarMensaje("Complete el contacto 2");
      return;
    }

    // Aquí después guardaremos todo en MySQL.

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Registro completado correctamente"),
        backgroundColor: Colors.green,
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const UsuarioLoginScreen(),
        ),
        (route) => false,
      );
    });
  }

  void mostrarMensaje(String mensaje) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensaje),
        backgroundColor: Colors.red,
      ),
    );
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
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget tarjetaContacto({
    required String titulo,
    required TextEditingController nombre,
    required TextEditingController telefono,
    required TextEditingController parentesco,
    required bool obligatorio,
  }) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              obligatorio ? "$titulo *" : titulo,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 110, 39, 112),
              ),
            ),

            const SizedBox(height: 15),

            campo(
              controller: nombre,
              label: "Nombre completo",
              icon: Icons.person,
            ),

            const SizedBox(height: 12),

            campo(
              controller: telefono,
              label: "Teléfono",
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 12),

            campo(
              controller: parentesco,
              label: "Parentesco",
              icon: Icons.family_restroom,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    nombre1Controller.dispose();
    telefono1Controller.dispose();
    parentesco1Controller.dispose();

    nombre2Controller.dispose();
    telefono2Controller.dispose();
    parentesco2Controller.dispose();

    nombre3Controller.dispose();
    telefono3Controller.dispose();
    parentesco3Controller.dispose();

    nombre4Controller.dispose();
    telefono4Controller.dispose();
    parentesco4Controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Contactos de emergencia"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.contact_emergency,
              size: 70,
              color: morado,
            ),

            const SizedBox(height: 10),

            const Text(
              "Contactos familiares",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Registra hasta 4 contactos de emergencia. "
              "Los dos primeros son obligatorios.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            tarjetaContacto(
              titulo: "Contacto 1",
              nombre: nombre1Controller,
              telefono: telefono1Controller,
              parentesco: parentesco1Controller,
              obligatorio: true,
            ),

            tarjetaContacto(
              titulo: "Contacto 2",
              nombre: nombre2Controller,
              telefono: telefono2Controller,
              parentesco: parentesco2Controller,
              obligatorio: true,
            ),

            tarjetaContacto(
              titulo: "Contacto 3",
              nombre: nombre3Controller,
              telefono: telefono3Controller,
              parentesco: parentesco3Controller,
              obligatorio: false,
            ),

            tarjetaContacto(
              titulo: "Contacto 4",
              nombre: nombre4Controller,
              telefono: telefono4Controller,
              parentesco: parentesco4Controller,
              obligatorio: false,
            ),

            const SizedBox(height: 5),

            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: registrar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: morado,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  "FINALIZAR REGISTRO",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}