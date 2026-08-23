import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';
class EditAdminScreen extends StatefulWidget {
  final String id;
  final String nombre;
  final String segundoNombre;
  final String apellidoPaterno;
  final String apellidoMaterno;
  final String ci;
  final String telefono;
  final String correo;
  final String cargo;
  final String usuario;
  final String password;
  final bool estado;

  const EditAdminScreen({
    super.key,
    required this.id,
    required this.nombre,
    required this.segundoNombre,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.ci,
    required this.telefono,
    required this.correo,
    required this.cargo,
    required this.usuario,
    required this.password,
    required this.estado,
  });

  @override
  State<EditAdminScreen> createState() => _EditAdminScreenState();
}

class _EditAdminScreenState extends State<EditAdminScreen> {
  late TextEditingController nombreController;
  late TextEditingController segundoNombreController;
  late TextEditingController apellidoPaternoController;
  late TextEditingController apellidoMaternoController;
  late TextEditingController ciController;
  late TextEditingController telefonoController;
  late TextEditingController correoController;
  late TextEditingController cargoController;
  late TextEditingController usuarioController;
  late TextEditingController passwordController;

  late bool estado;

  @override
  void initState() {
    super.initState();

    nombreController = TextEditingController(text: widget.nombre);
    segundoNombreController =
        TextEditingController(text: widget.segundoNombre);
    apellidoPaternoController =
        TextEditingController(text: widget.apellidoPaterno);
    apellidoMaternoController =
        TextEditingController(text: widget.apellidoMaterno);
    ciController = TextEditingController(text: widget.ci);
    telefonoController =
        TextEditingController(text: widget.telefono);
    correoController =
        TextEditingController(text: widget.correo);
    cargoController =
        TextEditingController(text: widget.cargo);
    usuarioController =
        TextEditingController(text: widget.usuario);
    passwordController =
        TextEditingController(text: widget.password);

    estado = widget.estado;
  }
  Future<void> guardarCambios() async {

  final respuesta = await http.post(
    Uri.parse("${Api.baseUrl}/administradores/editar.php"),
    body: {
      "id": widget.id,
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
          "Administrador actualizado correctamente",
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
                      Icons.edit_note,
                      size: 90,
                      color: Color.fromARGB(255, 125, 46, 125),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "Editar Administrador",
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
                        onPressed: guardarCambios,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color.fromARGB(255, 125, 46, 125),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          "GUARDAR CAMBIOS",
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