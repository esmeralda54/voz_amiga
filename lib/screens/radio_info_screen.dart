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
        title: const Text("Radio VIO-Bolvia "),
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
            colors: [
              Color.fromARGB(255, 191, 152, 201), 
              Color.fromARGB(255, 178, 70, 182),
              Color.fromARGB(255, 110, 39, 112),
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
                  "Misión",
                  "Consolidar una plataforma de comunicación digital de referencia Brasilista, pionera en el uso de nuevos formatos sonoros y tecnologías emergentes, que conecte la voz de nuestros estudiantes con un espacio inclusivo, dinámico, participativo que impulse el liderazgo, la libertad de expresión y el pensamiento crítico, transformándolos en creadores de contenido conscientes, responsables, sirviendo como puente de integración entre las distintas áreas de conocimiento y con impacto positivo en su entorno.",
                ),

                const SizedBox(height: 15),

                _tarjeta(
                  "Visión",
                  "Democratizar la voz de los estudiantes y enriquecer su formación integral mediante la investigación, producción y difusión diaria de contenidos sonoros digitales, promoviendo el pensamiento crítico, la creatividad, las competencias tecnológicas y la integración de toda la comunidad educativa Brasilista, con disciplina, respeto, honetidad solidaridad y tolerancia basada en comunicacion interactiva.",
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
                      foregroundColor: Color.fromARGB(255, 125, 46, 125),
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
              color: Color.fromARGB(255, 125, 46, 125),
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