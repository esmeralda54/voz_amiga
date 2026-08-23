import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../config/api.dart';
import 'add_admin_screen.dart';
import 'edit_admin_screen.dart';

class AdminListScreen extends StatefulWidget {
  const AdminListScreen({super.key});

  @override
  State<AdminListScreen> createState() => _AdminListScreenState();
}

class _AdminListScreenState extends State<AdminListScreen> {
  List administradores = [];

  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarAdministradores();
  }

  Future<void> cargarAdministradores() async {
    try {
      final respuesta = await http.get(
        Uri.parse("${Api.baseUrl}/administradores/listar.php"),
      );

      final datos = jsonDecode(respuesta.body);

      if (datos["success"]) {
        setState(() {
          administradores = datos["administradores"];

          cargando = false;
        });
      }
    } catch (e) {
      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> eliminarAdministrador(String id) async {
    final respuesta = await http.post(
      Uri.parse("${Api.baseUrl}/administradores/eliminar.php"),
      body: {"id": id},
    );

    final datos = jsonDecode(respuesta.body);

    if (datos["success"]) {
      cargarAdministradores();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 125, 46, 125),
        centerTitle: true,
        title: const Text(
          "Administradores",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : administradores.isEmpty
          ? const Center(child: Text("No existen administradores"))
          : ListView.builder(
              padding: const EdgeInsets.all(10),

              itemCount: administradores.length,

              itemBuilder: (context, index) {
                final admin = administradores[index];

                return Card(
                  elevation: 5,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  margin: const EdgeInsets.symmetric(vertical: 8),

                  child: Padding(
                    padding: const EdgeInsets.all(15),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        CircleAvatar(
                          radius: 28,

                          backgroundColor: Color.fromARGB(255, 125, 46, 125),

                          child: Text(
                            admin["usuario"][0].toUpperCase(),

                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                "${admin["nombre"]} ${admin["apellidoPaterno"]}",

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(admin["cargo"]),

                              const SizedBox(height: 5),

                              Text(admin["correo"]),

                              const SizedBox(height: 10),

                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),

                                decoration: BoxDecoration(
                                  color: admin["estado"]
                                      ? Colors.green
                                      : Colors.red,

                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: Text(
                                  admin["estado"] ? "Activo" : "Inactivo",

                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 10),

                        Column(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),

                              onPressed: () {
                                Navigator.push(
                                  context,

                                  MaterialPageRoute(
                                    builder: (_) => EditAdminScreen(
                                      id: admin["id"].toString(),

                                      nombre: admin["nombre"],

                                      segundoNombre: admin["segundoNombre"],

                                      apellidoPaterno: admin["apellidoPaterno"],

                                      apellidoMaterno: admin["apellidoMaterno"],

                                      ci: admin["ci"],

                                      telefono: admin["telefono"],

                                      correo: admin["correo"],

                                      cargo: admin["cargo"],

                                      usuario: admin["usuario"],

                                      password: admin["password"],

                                      estado: admin["estado"],
                                    ),
                                  ),
                                ).then((_) {
                                  cargarAdministradores();
                                });
                              },
                            ),
                            const SizedBox(height: 10),

                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                bool eliminar =
                                    await showDialog(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        title: const Text("Eliminar"),
                                        content: const Text(
                                          "¿Desea eliminar este administrador?",
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context, false);
                                            },
                                            child: const Text("Cancelar"),
                                          ),

                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context, true);
                                            },
                                            child: const Text("Eliminar"),
                                          ),
                                        ],
                                      ),
                                    ) ??
                                    false;

                                if (eliminar) {
                                  eliminarAdministrador(admin["id"].toString());
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF2E7D32),

        icon: const Icon(Icons.person_add, color: Colors.white),

        label: const Text("Agregar", style: TextStyle(color: Colors.white)),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddAdminScreen()),
          ).then((_) {
            cargarAdministradores();
          });
        },
      ),
    );
  }
}
