import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactosAyudaScreen extends StatelessWidget {
  const ContactosAyudaScreen({super.key});

  Future<void> llamar(String numero) async {
    final Uri url = Uri.parse("tel:$numero");

    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Contactos de ayuda"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.phone_in_talk,
            size: 75,
            color: Colors.green,
          ),

          const SizedBox(height: 15),

          const Text(
            "Contactos importantes",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: morado,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Si necesitas ayuda, puedes comunicarte con "
            "los siguientes servicios.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          contacto(
            context: context,
            titulo: "Emergencias - Policía Boliviana",
            numero: "110",
            descripcion:
                "Para situaciones de emergencia y peligro inmediato.",
            icono: Icons.local_police,
            color: Colors.red,
          ),

          contacto(
            context: context,
            titulo: "FELCV",
            numero: "800 14 0348",
            descripcion:
                "Línea gratuita relacionada con la atención "
                "de hechos de violencia contra las mujeres.",
            icono: Icons.support_agent,
            color: morado,
          ),

          contacto(
            context: context,
            titulo: "Defensoría del Pueblo",
            numero: "800 10 8004",
            descripcion:
                "Línea gratuita para orientación y atención "
                "sobre vulneración de derechos.",
            icono: Icons.balance,
            color: Colors.blue,
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              "También puedes acudir al SLIM de tu municipio "
              "o a la FELCV más cercana para solicitar orientación.",
              textAlign: TextAlign.center,
              style: TextStyle(
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget contacto({
    required BuildContext context,
    required String titulo,
    required String numero,
    required String descripcion,
    required IconData icono,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(
              icono,
              size: 45,
              color: color,
            ),

            const SizedBox(height: 10),

            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              numero,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              descripcion,
              textAlign: TextAlign.center,
              style: const TextStyle(
                height: 1.4,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => llamar(numero),
                icon: const Icon(Icons.call),
                label: const Text("LLAMAR"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}