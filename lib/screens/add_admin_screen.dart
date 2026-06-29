import 'package:flutter/material.dart';
//import '/models/admin_user.dart';
//import '/services/admin_service.dart';
import 'package:radio_educativa/models/admin_user.dart';
import 'package:radio_educativa/services/admin_service.dart';
//panel de administradores donde se pueden agregar a mas o eliminar editar 

class AddAdminScreen extends StatefulWidget {
  const AddAdminScreen({super.key});

  @override
  State<AddAdminScreen> createState() =>
      _AddAdminScreenState();
}

class _AddAdminScreenState
    extends State<AddAdminScreen> {

  final usuarioController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  void guardarAdministrador() {

    if (usuarioController.text.isEmpty ||
        passwordController.text.isEmpty) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Complete todos los campos",
          ),
        ),
      );

      return;
    }

    AdminService.administradores.add(
      AdminUser(
        usuario: usuarioController.text,
        password: passwordController.text,
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Agregar Administrador",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller:
                  usuarioController,
              decoration:
                  const InputDecoration(
                labelText: "Usuario",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  passwordController,
              obscureText: true,
              decoration:
                  const InputDecoration(
                labelText: "Contraseña",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed:
                  guardarAdministrador,
              child: const Text(
                "Guardar",
              ),
            ),
          ],
        ),
      ),
    );
  }
}