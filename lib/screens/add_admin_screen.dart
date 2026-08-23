//import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';

class AddAdminScreen extends StatefulWidget {
  const AddAdminScreen({super.key});

  @override
  State<AddAdminScreen> createState() => _AddAdminScreenState();
}

class _AddAdminScreenState extends State<AddAdminScreen> {
  final nombreController = TextEditingController();
  final segundoNombreController = TextEditingController();
  final apellidoPaternoController = TextEditingController();
  final apellidoMaternoController = TextEditingController();
  final ciController = TextEditingController();
  final telefonoController = TextEditingController();
  final correoController = TextEditingController();
  final cargoController = TextEditingController();
  final usuarioController = TextEditingController();
  final passwordController = TextEditingController();

  bool estado = true;

Future<void> guardarAdministrador() async {

  if (nombreController.text.isEmpty ||
      apellidoPaternoController.text.isEmpty ||
      usuarioController.text.isEmpty ||
      passwordController.text.isEmpty) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Complete los campos obligatorios"),
      ),
    );

    return;
  }

  final respuesta = await http.post(
    Uri.parse(
      "${Api.baseUrl}/administradores/agregar.php",
    ),
    body: {
      "nombre": nombreController.text,
      "segundoNombre": segundoNombreController.text,
      "apellidoPaterno": apellidoPaternoController.text,
      "apellidoMaterno": apellidoMaternoController.text,
      "ci": ciController.text,
      "telefono": telefonoController.text,
      "correo": correoController.text,
      "cargo": cargoController.text,
      "usuario": usuarioController.text,
      "password": passwordController.text,
      "estado": estado ? "1" : "0",
    },
  );

  final datos = jsonDecode(respuesta.body);

  if (!mounted) return;
  if (datos["success"]) {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Administrador registrado correctamente",
        ),
      ),
    );

    Navigator.pop(context);

  } else {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(datos["mensaje"]),
      ),
    );

  }
}
  Widget campo({
    required TextEditingController controller,
    required String texto,
    required IconData icono,
    bool ocultar = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: ocultar,
        decoration: InputDecoration(
          labelText: texto,
          prefixIcon: Icon(icono),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 191, 152, 201), // Amarillo vibrante
              Color.fromARGB(255, 178, 70, 182), // Verde medio
              Color.fromARGB(255, 110, 39, 112),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.admin_panel_settings,
                      size: 90,
                      color: Color.fromARGB(255, 125, 46, 125),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Registrar Administrador",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 125, 46, 125),
                      ),
                    ),
                    const SizedBox(height: 25),
                    campo(
                      controller: nombreController,
                      texto: "Nombre",
                      icono: Icons.person,
                    ),

                    campo(
                      controller: segundoNombreController,
                      texto: "Segundo Nombre",
                      icono: Icons.person_outline,
                    ),

                    campo(
                      controller: apellidoPaternoController,
                      texto: "Apellido Paterno",
                      icono: Icons.badge,
                    ),

                    campo(
                      controller: apellidoMaternoController,
                      texto: "Apellido Materno",
                      icono: Icons.badge_outlined,
                    ),

                    campo(
                      controller: ciController,
                      texto: "Carnet de Identidad",
                      icono: Icons.credit_card,
                    ),

                    campo(
                      controller: telefonoController,
                      texto: "Teléfono",
                      icono: Icons.phone,
                    ),

                    campo(
                      controller: correoController,
                      texto: "Correo Electrónico",
                      icono: Icons.email,
                    ),

                    campo(
                      controller: cargoController,
                      texto: "Cargo",
                      icono: Icons.work,
                    ),

                    campo(
                      controller: usuarioController,
                      texto: "Usuario",
                      icono: Icons.account_circle,
                    ),

                    campo(
                      controller: passwordController,
                      texto: "Contraseña",
                      icono: Icons.lock,
                      ocultar: true,
                    ),

                    SwitchListTile(
                      activeColor: Color.fromARGB(255, 125, 46, 125),
                      title: const Text(
                        "Administrador Activo",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      value: estado,
                      onChanged: (value) {
                        setState(() {
                          estado = value;
                        });
                      },
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: guardarAdministrador,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 125, 46, 125),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "GUARDAR ADMINISTRADOR",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Cancelar",
                        style: TextStyle(
                          color: Color.fromARGB(255, 125, 46, 125),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}