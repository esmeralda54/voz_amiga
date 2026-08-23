import 'package:flutter/material.dart';
import 'upload_audio_screen.dart';
import 'audio_list_screen.dart';
import 'admin_list_screen.dart';
//import 'add_admin_screen.dart';
//import 'audio_list_screen.dart';
//panel administrador primera parte donde se ven las funcionalidades

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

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
            colors: [Color.fromARGB(255, 191, 152, 201), Color.fromARGB(255, 178, 70, 182), Color.fromARGB(255, 110, 39, 112)],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const Icon(
                  Icons.admin_panel_settings,
                  size: 90,
                  color: Colors.white,
                ),

                const SizedBox(height: 10),

                const Text(
                  "Panel Administrador",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),

                _botonMenu(
                  context,
                  icono: Icons.upload_file,
                  texto: "Subir Audio",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const UploadAudioScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                _botonMenu(
                  context,
                  icono: Icons.library_music,
                  texto: "Lista de Audios",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AudioListScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                _botonMenu(
                  context,
                  icono: Icons.edit,
                  texto: "Administradores",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminListScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 20),

                /*_botonMenu(
                  context,
                  icono: Icons.delete,
                  texto: "Eliminar Audio",
                  onTap: () {},
                ),*/

                const Spacer(),

                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.logout),
                    label: const Text(
                      "Cerrar Sesión",
                      style: TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _botonMenu(
    BuildContext context, {
    required IconData icono,
    required String texto,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 70,
      child: ElevatedButton.icon(
        icon: Icon(icono, size: 30),
        label: Text(
          texto,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Color.fromARGB(255, 125, 46, 125),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        onPressed: onTap,
      ),
    );
  }
}
