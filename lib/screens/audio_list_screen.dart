import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config/api.dart';
//import 'edit_audio_screen.dart';

class AudioListScreen extends StatefulWidget {
  const AudioListScreen({super.key});

  @override
  State<AudioListScreen> createState() => _AudioListScreenState();
}

class _AudioListScreenState extends State<AudioListScreen> {
  List audios = [];

  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarAudios();
  }

  Future<void> cargarAudios() async {
    try {
      final respuesta = await http.get(
        Uri.parse("${Api.baseUrl}/audios/listar.php"),
      );

      final datos = jsonDecode(respuesta.body);

      if (datos["success"] == true) {
        setState(() {
          audios = datos["audios"];

          cargando = false;
        });
      } else {
        setState(() {
          cargando = false;
        });
      }
    } catch (e) {
      setState(() {
        cargando = false;
      });

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error al cargar audios: $e")));
    }
  }

  Future<void> activarAudio(String id) async {
    try {
      final respuesta = await http.post(
        Uri.parse("${Api.baseUrl}/audios/activar.php"),
        body: {"id": id},
      );

      final datos = jsonDecode(respuesta.body);

      if (datos["success"] == true) {
        await cargarAudios();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Audio activado correctamente")),
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(datos["mensaje"] ?? "No se pudo activar el audio"),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  Future<void> eliminarAudio(String id) async {
    try {
      final respuesta = await http.post(
        Uri.parse("${Api.baseUrl}/audios/eliminar.php"),
        body: {"id": id},
      );

      final datos = jsonDecode(respuesta.body);

      if (datos["success"] == true) {
        await cargarAudios();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Audio eliminado correctamente")),
        );
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(datos["mensaje"] ?? "No se pudo eliminar el audio"),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error al eliminar: $e")));
    }
  }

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
          child: Column(
            children: [
              const SizedBox(height: 15),

              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),

                  const Expanded(
                    child: Text(
                      "Lista de Audios",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 50),
                ],
              ),

              const SizedBox(height: 15),

              Expanded(
                child: cargando
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : audios.isEmpty
                    ? const Center(
                        child: Text(
                          "No hay audios registrados",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: audios.length,
                        itemBuilder: (context, index) {
                          final audio = audios[index];

                          final bool activo =
                              audio["activo"] == true ||
                              audio["activo"] == 1 ||
                              audio["activo"].toString() == "1";

                          return Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: const [
                                BoxShadow(color: Colors.black26, blurRadius: 8),
                              ],
                            ),

                            child: ListTile(
                              contentPadding: const EdgeInsets.all(15),

                              leading: CircleAvatar(
                                backgroundColor: activo
                                    ? Colors.amber
                                    : Colors.green,

                                child: Icon(
                                  activo ? Icons.star : Icons.music_note,
                                  color: Colors.white,
                                ),
                              ),

                              title: Text(
                                audio["titulo"].toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),

                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                  activo
                                      ? "⭐ AUDIO ACTIVO"
                                      : "Audio disponible",
                                  style: TextStyle(
                                    color: activo ? Colors.orange : Colors.grey,
                                    fontWeight: activo
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),

                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.star,
                                      color: activo
                                          ? Colors.orange
                                          : Colors.grey,
                                      size: 30,
                                    ),

                                    tooltip: activo
                                        ? "Audio activo"
                                        : "Activar audio",

                                    onPressed: activo
                                        ? null
                                        : () {
                                            activarAudio(
                                              audio["id"].toString(),
                                            );
                                          },
                                  ),

                                  IconButton(
  icon: Icon(
    Icons.delete,
    color: activo
        ? Colors.grey
        : Colors.red,
  ),

  tooltip: activo
      ? "No se puede eliminar el audio activo"
      : "Eliminar audio",

  onPressed: activo
      ? () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "No puedes eliminar el audio activo. Activa otro audio primero.",
              ),
            ),
          );
        }
      : () async {

          final confirmar =
              await showDialog<bool>(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text(
                  "Eliminar audio",
                ),

                content: Text(
                  "¿Desea eliminar \"${audio["titulo"]}\"?",
                ),

                actions: [

                  TextButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                        false,
                      );
                    },
                    child: const Text(
                      "Cancelar",
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                        true,
                      );
                    },
                    child: const Text(
                      "Eliminar",
                    ),
                  ),
                ],
              );
            },
          );

          if (confirmar == true) {
            await eliminarAudio(
              audio["id"].toString(),
            );
          }
        },
),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
