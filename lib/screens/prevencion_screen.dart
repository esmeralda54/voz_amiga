import 'package:flutter/material.dart';

class PrevencionScreen extends StatelessWidget {
  const PrevencionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Prevención"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.health_and_safety,
            size: 75,
            color: Colors.orange,
          ),

          const SizedBox(height: 15),

          const Text(
            "Prevención de la violencia",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: morado,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Reconocer algunas señales puede ayudar a buscar "
            "orientación y apoyo oportunamente.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          senal(
            icono: Icons.warning_amber,
            titulo: "Control excesivo",
            texto:
                "Una persona intenta controlar con quién hablas, "
                "dónde vas, cómo te vistes o qué haces.",
          ),

          senal(
            icono: Icons.phone_locked,
            titulo: "Control del teléfono",
            texto:
                "Revisa tus mensajes, llamadas o redes sociales "
                "sin tu consentimiento.",
          ),

          senal(
            icono: Icons.people,
            titulo: "Aislamiento",
            texto:
                "Intenta alejarte de familiares, amistades o "
                "personas que pueden brindarte apoyo.",
          ),

          senal(
            icono: Icons.warning,
            titulo: "Amenazas e intimidación",
            texto:
                "Utiliza amenazas, insultos o intimidación para "
                "generar miedo o controlar tus decisiones.",
          ),

          senal(
            icono: Icons.account_balance_wallet,
            titulo: "Control económico",
            texto:
                "Controla tu dinero, tus ingresos o te impide "
                "acceder a recursos económicos.",
          ),

          senal(
            icono: Icons.psychology,
            titulo: "Violencia psicológica",
            texto:
                "Humillaciones, insultos, amenazas o conductas "
                "que buscan afectar tu autoestima y bienestar.",
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.lightbulb,
                  color: Colors.orange,
                  size: 35,
                ),

                SizedBox(height: 10),

                Text(
                  "Recuerda",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "La violencia no es normal ni es culpa de la víctima. "
                  "Buscar apoyo de familiares, amistades o instituciones "
                  "puede ser un paso importante.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget senal({
    required IconData icono,
    required String titulo,
    required String texto,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icono,
              size: 32,
              color: const Color.fromARGB(255, 110, 39, 112),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 7),

                  Text(
                    texto,
                    style: const TextStyle(
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}