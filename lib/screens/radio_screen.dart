import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

import 'info_screen.dart';
import 'login_screen.dart';
import '../config/api.dart';

class RadioScreen extends StatefulWidget {
  const RadioScreen({super.key});

  @override
  State<RadioScreen> createState() => _RadioScreenState();
}

class _RadioScreenState extends State<RadioScreen> {
  final AudioPlayer reproductor = AudioPlayer();

  bool reproduciendo = false;
  double volumen = 50;

  String tituloAudio = "Cargando audio...";
  String? archivoAudio;

  @override
  void initState() {
    super.initState();

    cargarAudioActivo();

    reproductor.onPlayerStateChanged.listen((estado) {
      if (!mounted) return;

      setState(() {
        reproduciendo = estado == PlayerState.playing;
      });
    });
  }

  // ==========================================================
  // CARGAR AUDIO ACTIVO DESDE MYSQL
  // ==========================================================

  Future<void> cargarAudioActivo() async {
    try {
      final respuesta = await http.get(
        Uri.parse("${Api.baseUrl}/audios/activo.php"),
      );

      debugPrint("RESPUESTA PHP: ${respuesta.body}");

      final datos = jsonDecode(respuesta.body);

      if (datos["success"] == true && datos["audio"] != null) {
        final audio = datos["audio"];

        if (!mounted) return;

        setState(() {
          tituloAudio = audio["titulo"].toString();
          archivoAudio = audio["archivo"].toString();
        });
      } else {
        if (!mounted) return;

        setState(() {
          tituloAudio = "No hay audio disponible";
          archivoAudio = null;
        });
      }
    } catch (e) {
      debugPrint("ERROR AL CARGAR AUDIO: $e");

      if (!mounted) return;

      setState(() {
        tituloAudio = "Error al cargar audio";
        archivoAudio = null;
      });
    }
  }

  // ==========================================================
  // REPRODUCIR / PAUSAR AUDIO
  // ==========================================================

  Future<void> reproducirOParar() async {
  if (archivoAudio == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("No hay ningún audio disponible"),
      ),
    );
    return;
  }

  try {
    if (reproduciendo) {
      await reproductor.pause();
    } else {
      final url =
          "${Api.baseUrl}/uploads/audios/$archivoAudio";

      debugPrint("URL DEL AUDIO: $url");

      await reproductor.play(
        UrlSource(url),
      );

      await reproductor.setVolume(volumen / 100);
    }
  } catch (e) {
    if (!mounted) return;

    debugPrint("ERROR AUDIO: $e");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("No se pudo reproducir el audio: $e"),
      ),
    );
  }
}

  // ==========================================================
  // INTERFAZ
  // ==========================================================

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
            colors: [
              Color.fromARGB(255, 191, 152, 201), // Amarillo vibrante
              Color.fromARGB(255, 178, 70, 182), // Verde medio
              Color.fromARGB(255, 110, 39, 112),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: SingleChildScrollView(
              child: Column(
                children: [

                  // ==================================================
                  // BARRA SUPERIOR
                  // ==================================================

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 30,
                        ),

                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),

                      Row(
                        children: [

                          IconButton(
                            icon: const Icon(
                              Icons.info_outline,
                              color: Colors.white,
                              size: 30,
                            ),

                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const InfoScreen(),
                                ),
                              );
                            },
                          ),

                          IconButton(
                            icon: const Icon(
                              Icons.admin_panel_settings,
                              color: Colors.white,
                              size: 30,
                            ),

                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const LoginScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // TITULO
                  // ==================================================

                  const Text(
                    "Bienvenidos",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const Text(
                    "Radio Online Bolivia",
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // LOGO
                  // ==================================================

                  Container(
                    height: 180,
                    width: 180,

                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 30,
                        ),
                      ],
                    ),

                    child: ClipOval(
                      child: Image.asset(
                        'assets/img/logoo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Colaborando y Previniendo",

                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ==================================================
                  // NOMBRE DEL AUDIO
                  // ==================================================

                  Text(
                    tituloAudio,
                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // ==================================================
                  // BOTON PLAY
                  // ==================================================

                  GestureDetector(
                    onTap: reproducirOParar,

                    child: Container(
                      height: 100,
                      width: 100,

                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 15,
                          ),
                        ],
                      ),

                      child: Icon(
                        reproduciendo
                            ? Icons.pause
                            : Icons.play_arrow,

                        size: 60,
                        color: Color.fromARGB(255, 125, 46, 125),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // ==================================================
                  // EN VIVO
                  // ==================================================

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: const [

                      Icon(
                        Icons.circle,
                        color: Colors.red,
                        size: 12,
                      ),

                      SizedBox(width: 8),

                      Text(
                        "EN VIVO",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // ==================================================
                  // VOLUMEN
                  // ==================================================

                  Slider(
                    value: volumen,
                    min: 0,
                    max: 100,

                    activeColor: Colors.yellow,
                    inactiveColor: Colors.white54,

                    onChanged: (value) async {

                      setState(() {
                        volumen = value;
                      });

                      await reproductor.setVolume(
                        value / 100,
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  // ==================================================
                  // ESTADO
                  // ==================================================

                  Text(
                    reproduciendo
                        ? "Estado: Reproduciendo 🎵"
                        : "Estado: Detenido",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // CERRAR REPRODUCTOR
  // ==========================================================

  @override
  void dispose() {
    reproductor.dispose();
    super.dispose();
  }
}