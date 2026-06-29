import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class RadioInfoScreen extends StatelessWidget {
  const RadioInfoScreen({super.key});
  Future<void> abrirFacebook() async {
    final Uri url = Uri.parse(
      "https://www.facebook.com/share/1BiiSv96md//TU_PAGINA",
    );

    await launchUrl(url, mode: LaunchMode.externalApplication,);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Radio Educativa Brasil"),
        centerTitle: true,
        backgroundColor: const Color(0xFF2E7D32),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFF176),
              Color(0xFF8BC34A),
              Color(0xFF2E7D32),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.white,
                  backgroundImage: const AssetImage(
                    "assets/img/logo.png",
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  "RADIO ONLINE BRASIL",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                _tarjeta(
                  "Historia",
                  "La radio online Brasil-tarde fue fundada el 20 de noviembre 2025",
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  "Objetivo",
                  "Promover la educación, la cultura y la comunicación mediante programas radiales dirigidos a la comunidad educativa.",
                ),

                const SizedBox(height: 20),

                _tarjeta(
                  "Programación",
                  "De lunes a viernes ",
                ),

                const SizedBox(height: 20),

                _tarjeta(
                  "Ubicación",
                  "Rio Seco Extranca, zona Brasil, La Paz, El Alto, Bolivia",
                ),

                const SizedBox(height: 30),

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
                      foregroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(18),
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

  Widget _tarjeta(String titulo, String contenido) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            titulo,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            contenido,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}