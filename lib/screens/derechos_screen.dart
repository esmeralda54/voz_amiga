import 'package:flutter/material.dart';

class DerechosScreen extends StatelessWidget {
  const DerechosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const morado = Color.fromARGB(255, 110, 39, 112);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mis derechos"),
        backgroundColor: morado,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Icon(
            Icons.balance,
            size: 75,
            color: morado,
          ),

          const SizedBox(height: 15),

          const Text(
            "Conoce tus derechos",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: morado,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "En Bolivia, la Ley N.º 348 establece medidas para "
            "garantizar a las mujeres una vida libre de violencia.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 25),

          derecho(
            icono: Icons.shield,
            titulo: "Derecho a vivir sin violencia",
            texto:
                "Toda mujer tiene derecho a vivir una vida libre de "
                "violencia física, psicológica, sexual, económica, "
                "patrimonial y otras formas de violencia.",
          ),

          derecho(
            icono: Icons.gavel,
            titulo: "Derecho a denunciar",
            texto:
                "Puedes denunciar hechos de violencia ante las "
                "instituciones correspondientes. La denuncia puede "
                "ser realizada por la víctima o por una persona que "
                "conozca o haya presenciado el hecho.",
          ),

          derecho(
            icono: Icons.support_agent,
            titulo: "Derecho a recibir atención",
            texto:
                "Las instituciones encargadas de atender estos casos "
                "deben brindar orientación y atención a las víctimas.",
          ),

          derecho(
            icono: Icons.lock,
            titulo: "Derecho a la protección",
            texto:
                "Las autoridades pueden adoptar medidas de protección "
                "cuando exista una situación de violencia o riesgo.",
          ),

          derecho(
            icono: Icons.favorite,
            titulo: "Derecho a ser tratada con respeto",
            texto:
                "La víctima debe recibir un trato digno, respetuoso "
                "y sin discriminación durante la atención.",
          ),

          derecho(
            icono: Icons.money_off,
            titulo: "Atención gratuita",
            texto:
                "Los servicios públicos destinados a la atención de "
                "víctimas de violencia contemplados en la normativa "
                "deben brindar atención gratuita.",
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade50,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              "Recuerda: conocer tus derechos es un primer paso "
              "para buscar ayuda y protección.",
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

  Widget derecho({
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
              color: const Color.fromARGB(255, 110, 39, 112),
              size: 32,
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