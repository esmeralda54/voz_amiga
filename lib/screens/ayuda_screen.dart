import 'package:flutter/material.dart';

class AyudaScreen extends StatelessWidget {
  const AyudaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("¿Dónde puedo acudir?"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.location_on,
            size: 75,
            color: Colors.red,
          ),

          const SizedBox(height: 15),

          const Text(
            "Busca ayuda",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: morado,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Si estás viviendo una situación de violencia, "
            "puedes acudir a diferentes instituciones en Bolivia.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          institucion(
            icono: Icons.local_police,
            titulo: "FELCV",
            subtitulo:
                "Fuerza Especial de Lucha Contra la Violencia",
            descripcion:
                "Unidad especializada de la Policía Boliviana "
                "para la atención de hechos de violencia.",
          ),

          institucion(
            icono: Icons.account_balance,
            titulo: "SLIM",
            subtitulo:
                "Servicio Legal Integral Municipal",
            descripcion:
                "Servicio municipal que brinda orientación "
                "y atención legal, psicológica y social.",
          ),

          institucion(
            icono: Icons.gavel,
            titulo: "Ministerio Público",
            subtitulo: "Fiscalía",
            descripcion:
                "Puedes acudir al Ministerio Público para "
                "realizar una denuncia y solicitar orientación.",
          ),

          institucion(
            icono: Icons.support_agent,
            titulo: "SEPDAVI",
            subtitulo:
                "Servicio Plurinacional de Asistencia a la Víctima",
            descripcion:
                "Brinda asistencia y orientación a víctimas "
                "dentro de sus competencias.",
          ),

          institucion(
            icono: Icons.balance,
            titulo: "Defensoría del Pueblo",
            subtitulo: "Protección de derechos humanos",
            descripcion:
                "Puedes acudir cuando consideres que tus "
                "derechos han sido vulnerados.",
          ),

          institucion(
            icono: Icons.groups,
            titulo: "Autoridades indígenas",
            subtitulo: "Según corresponda",
            descripcion:
                "En determinados contextos también pueden "
                "intervenir autoridades indígena originario campesinas.",
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              "Si existe peligro inmediato, busca un lugar seguro "
              "y solicita ayuda a los servicios de emergencia "
              "o a una persona de confianza.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget institucion({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required String descripcion,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 3,
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: Colors.deepPurple.shade100,
          child: Icon(
            icono,
            color: const Color.fromARGB(255, 110, 39, 112),
          ),
        ),
        title: Text(
          titulo,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 7),
          child: Text(
            "$subtitulo\n\n$descripcion",
            style: const TextStyle(
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}