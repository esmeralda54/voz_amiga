import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'derechos_screen.dart';
import 'ayuda_screen.dart';
import 'prevencion_screen.dart';
import 'contactos_ayuda_screen.dart';

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 125, 46, 125);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Información"),
        centerTitle: true,
        backgroundColor: morado,
        foregroundColor: Colors.white,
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
                const SizedBox(height: 10),

                Text(
                  "Conoce Más",
                  style: GoogleFonts.poppins(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  "Información, prevención y ayuda",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),

                const SizedBox(height: 35),

                // =========================
                // DERECHOS
                // =========================

                tarjetaInformacion(
                  context: context,
                  titulo: "Conoce tus derechos",
                  descripcion:
                      "Información sobre los derechos de las mujeres y las formas de violencia.",
                  icono: Icons.balance,
                  colorIcono: Colors.deepPurple.shade100,
                  colorIconoPrincipal: morado,
                  pantalla: const DerechosScreen(),
                ),

                const SizedBox(height: 20),

                // =========================
                // DÓNDE ACUDIR
                // =========================

                tarjetaInformacion(
                  context: context,
                  titulo: "¿Dónde puedo acudir?",
                  descripcion:
                      "Conoce las instituciones y servicios donde puedes solicitar orientación y ayuda.",
                  icono: Icons.location_on,
                  colorIcono: Colors.red.shade100,
                  colorIconoPrincipal: Colors.red,
                  pantalla: const AyudaScreen(),
                ),

                const SizedBox(height: 20),

                // =========================
                // CONTACTOS DE AYUDA
                // =========================

                tarjetaInformacion(
                  context: context,
                  titulo: "Contactos de ayuda",
                  descripcion:
                      "Encuentra información de instituciones y servicios de apoyo.",
                  icono: Icons.phone_in_talk,
                  colorIcono: Colors.green.shade100,
                  colorIconoPrincipal: Colors.green.shade700,
                  pantalla: const ContactosAyudaScreen(),
                ),

                const SizedBox(height: 20),

                // =========================
                // PREVENCIÓN
                // =========================

                tarjetaInformacion(
                  context: context,
                  titulo: "Prevención",
                  descripcion:
                      "Aprende a identificar señales de violencia y conoce medidas de prevención.",
                  icono: Icons.health_and_safety,
                  colorIcono: Colors.orange.shade100,
                  colorIconoPrincipal: Colors.orange.shade800,
                  pantalla: const PrevencionScreen(),
                ),

                const SizedBox(height: 30),

                // MENSAJE FINAL
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.95),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.favorite,
                        color: morado,
                        size: 35,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "No estás sola",
                        style: GoogleFonts.poppins(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: morado,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Informarte y pedir ayuda es un derecho. "
                        "Conocer tus opciones puede ayudarte a tomar decisiones "
                        "para protegerte.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    ],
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

  Widget tarjetaInformacion({
    required BuildContext context,
    required String titulo,
    required String descripcion,
    required IconData icono,
    required Color colorIcono,
    required Color colorIconoPrincipal,
    required Widget pantalla,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => pantalla,
          ),
        );
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),

          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              height: 75,
              width: 75,

              decoration: BoxDecoration(
                color: colorIcono,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Icon(
                icono,
                size: 40,
                color: colorIconoPrincipal,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    descripcion,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Color.fromARGB(255, 125, 46, 125),
            ),
          ],
        ),
      ),
    );
  }
}