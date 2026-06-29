import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:radio_educativa/models/audio.dart';
import 'package:radio_educativa/services/audio_service.dart';

//parte donde se suben los audios

class UploadAudioScreen extends StatefulWidget {
  const UploadAudioScreen({super.key});

  @override
  State<UploadAudioScreen> createState() =>
      _UploadAudioScreenState();
}

class _UploadAudioScreenState
    extends State<UploadAudioScreen> {

  final tituloController =
      TextEditingController();

  final descripcionController =
      TextEditingController();

  String nombreArchivo =
      "Ningún archivo seleccionado";

  Future<void> seleccionarAudio() async {
    FilePickerResult? result =
        await FilePicker.platform.pickFiles(
      type: FileType.audio,
    );

    if (result != null) {
      setState(() {
        nombreArchivo =
            result.files.single.name;
      });
    }
  }

  void guardarAudio() {
  if (tituloController.text.isEmpty ||
      descripcionController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Complete todos los campos"),
      ),
    );
    return;
  }

  Audio nuevoAudio = Audio(
    titulo: tituloController.text,
    descripcion: descripcionController.text,
    archivo: nombreArchivo,
  );

  AudioService.audios.add(nuevoAudio);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Audio guardado correctamente"),
    ),
  );

  tituloController.clear();
  descripcionController.clear();

  setState(() {
    nombreArchivo = "Ningún archivo seleccionado";
  });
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
            colors: [
              Color(0xFFFFF176),
              Color(0xFF8BC34A),
              Color(0xFF2E7D32),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(20),
            child: Column(
              children: [

                Row(
                  children: [

                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                    ),

                    const Expanded(
                      child: Text(
                        "Subir Audio",
                        textAlign:
                            TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(
                      width: 50,
                    ),
                  ],
                ),

                const SizedBox(
                    height: 30),

                Container(
                  padding:
                      const EdgeInsets.all(
                          20),

                  decoration:
                      BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius
                            .circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color:
                            Colors.black26,
                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      TextField(
                        controller:
                            tituloController,
                        decoration:
                            InputDecoration(
                          labelText:
                              "Título",
                          prefixIcon:
                              const Icon(
                            Icons.title,
                          ),
                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        15),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 20),

                      TextField(
                        controller:
                            descripcionController,
                        maxLines: 3,
                        decoration:
                            InputDecoration(
                          labelText:
                              "Descripción",
                          prefixIcon:
                              const Icon(
                            Icons.description,
                          ),
                          border:
                              OutlineInputBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        15),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 25),

                      SizedBox(
                        width:
                            double.infinity,
                        height: 55,
                        child:
                            ElevatedButton.icon(
                          onPressed:
                              seleccionarAudio,
                          icon:
                              const Icon(
                            Icons.audio_file,
                          ),
                          label:
                              const Text(
                            "Seleccionar Audio",
                          ),
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                Colors
                                    .green,
                            foregroundColor:
                                Colors
                                    .white,
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 15),

                      Container(
                        width:
                            double.infinity,
                        padding:
                            const EdgeInsets
                                .all(12),
                        decoration:
                            BoxDecoration(
                          color: Colors
                              .green
                              .shade50,
                          borderRadius:
                              BorderRadius
                                  .circular(
                                      10),
                        ),
                        child: Text(
                          nombreArchivo,
                          textAlign:
                              TextAlign
                                  .center,
                        ),
                      ),

                      const SizedBox(
                          height: 25),

                      SizedBox(
                        width:
                            double.infinity,
                        height: 55,
                        child:
                            ElevatedButton(
                          onPressed:
                              guardarAudio,
                          style:
                              ElevatedButton
                                  .styleFrom(
                            backgroundColor:
                                Colors
                                    .orange,
                            foregroundColor:
                                Colors
                                    .white,
                          ),
                          child:
                              const Text(
                            "Guardar Audio",
                            style:
                                TextStyle(
                              fontSize:
                                  18,
                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}