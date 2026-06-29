import 'package:flutter/material.dart';
import 'package:radio_educativa/screens/add_admin_screen.dart';
import 'package:radio_educativa/services/admin_service.dart';
import 'add_admin_screen.dart';
import 'edit_admin_screen.dart';
import 'package:radio_educativa/services/session_service.dart';

//parte de la lista de administradores 

class AdminListScreen extends StatefulWidget {
  const AdminListScreen({super.key});

  @override
  State<AdminListScreen> createState() => _AdminListScreenState();
}

class _AdminListScreenState extends State<AdminListScreen> {
  void eliminarAdmin(int index) {
    if (AdminService.administradores[index].usuario == "admin") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("No se puede eliminar el administrador principal"),
        ),
      );

      return;
    }

    setState(() {
      AdminService.administradores.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Administradores")),

      body: ListView.builder(
        itemCount: AdminService.administradores.length,

        itemBuilder: (context, index) {
          final admin = AdminService.administradores[index];

          return Card(
            margin: const EdgeInsets.all(10),

            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),

              title: Text(admin.usuario),

              subtitle: const Text("Administrador"),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (SessionService.usuarioActual == "admin" ||
                      SessionService.usuarioActual == admin.usuario)
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditAdminScreen(admin: admin),
                          ),
                        );

                        setState(() {});
                      },
                    ),

                  if (SessionService.usuarioActual == "admin")
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        eliminarAdmin(index);
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddAdminScreen()),
          );
        },
      ),
    );
    setState(() {});
  }
}
