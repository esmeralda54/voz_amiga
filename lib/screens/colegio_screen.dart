import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class ColegioScreen extends StatelessWidget {
  const ColegioScreen({super.key});
  Future<void> abrirFacebook() async {
    final Uri url = Uri.parse(
      "https://www.facebook.com/share/1bypu95cHt//TU_PAGINA",
    );

    await launchUrl(url, mode: LaunchMode.externalApplication,);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Unidad Educativa Brasil"),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 125, 46, 125),
      ),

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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                CircleAvatar(
                  radius: 100,
                  backgroundColor: Colors.white,
                  backgroundImage: const AssetImage("assets/img/logo_ue.jpg"),
                ),

                const SizedBox(height: 15),

                Text(
                  "UNIDAD EDUCATIVA BRASIL",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  titulo: "Historia de la Unidad educativa Brasil-Tarde",
                  contenido:
                      " la historia de la Unidad Educativa Brasil.",
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  titulo: "Misión",
                  contenido: " la misión de la institución.",
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  titulo: "Visión",
                  contenido: "la visión de la institución.",
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  titulo: "Valores",
                  contenido:
                      "Responsabilidad, respeto, solidaridad, honestidad y compromiso.",
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: abrirFacebook,
                    icon: const Icon(Icons.facebook),
                    label: const Text(
                      "Facebook Oficial",
                      style: TextStyle(fontSize: 18),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color.fromARGB(255, 125, 46, 125),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tarjeta({required String titulo, required String contenido}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 125, 46, 125),
            ),
          ),

          const SizedBox(height: 10),

          Text(contenido, style: const TextStyle(fontSize: 16, height: 1.5)),
        ],
      ),
    );
  }
}
