import 'package:flutter/material.dart';
import '../models/admin_user.dart';
//parte donde se puede editar administradores 

class EditAdminScreen extends StatefulWidget {
  final AdminUser admin;

  const EditAdminScreen({
    super.key,
    required this.admin,
  });

  @override
  State<EditAdminScreen> createState() =>
      _EditAdminScreenState();
}

class _EditAdminScreenState
    extends State<EditAdminScreen> {

  late TextEditingController usuarioController;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();

    usuarioController =
        TextEditingController(
      text: widget.admin.usuario,
    );

    passwordController =
        TextEditingController(
      text: widget.admin.password,
    );
  }

  void guardarCambios() {

    setState(() {
      widget.admin.usuario =
          usuarioController.text;

      widget.admin.password =
          passwordController.text;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Editar Administrador",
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
              decoration:
                  const InputDecoration(
                labelText: "Contraseña",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed:
                  guardarCambios,
              child: const Text(
                "Guardar Cambios",
              ),
            ),
          ],
        ),
      ),
    );
  }
}