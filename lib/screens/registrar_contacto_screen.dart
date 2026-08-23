import 'package:flutter/material.dart';
import '../services/contacto_service.dart';

class RegistrarContactoScreen extends StatefulWidget {
  const RegistrarContactoScreen({super.key});

  @override
  State<RegistrarContactoScreen> createState() =>
      _RegistrarContactoScreenState();
}

class _RegistrarContactoScreenState extends State<RegistrarContactoScreen> {
  final nombreController = TextEditingController();
  final telefonoController = TextEditingController();
  final parentescoController = TextEditingController();
  final correoController = TextEditingController();

  bool guardando = false;

  Future<void> guardarContacto() async {
    if (nombreController.text.isEmpty ||
        telefonoController.text.isEmpty ||
        parentescoController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Complete los campos obligatorios"),
        ),
      );
      return;
    }

    setState(() => guardando = true);

    final exito = await ContactoService.registrarContacto(
      nombreController.text.trim(),
      telefonoController.text.trim(),
      parentescoController.text.trim(),
      correoController.text.trim(),
    );

    if (!mounted) return;

    setState(() => guardando = false);

    if (exito) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Contacto registrado correctamente"),
        ),
      );
      nombreController.clear();
      telefonoController.clear();
      parentescoController.clear();
      correoController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No se pudo registrar el contacto"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contactos Familiares"),
        backgroundColor: const Color.fromARGB(255, 110, 39, 112),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Registrar contacto familiar",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: "Nombre completo",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: telefonoController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Teléfono",
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: parentescoController,
                decoration: InputDecoration(
                  labelText: "Parentesco (ej. madre, hermano)",
                  prefixIcon: const Icon(Icons.family_restroom),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: correoController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: "Correo (opcional)",
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: guardando ? null : guardarContacto,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color.fromARGB(255, 110, 39, 112),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: guardando
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "GUARDAR CONTACTO",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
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