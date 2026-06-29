import 'package:flutter/material.dart';
import 'package:radio_educativa/services/audio_service.dart';
import 'package:radio_educativa/models/audio.dart';
import 'edit_audio_screen.dart';

// la parte de subir audio 

class AudioListScreen extends StatefulWidget {
  const AudioListScreen({super.key});

  @override
  State<AudioListScreen> createState() => _AudioListScreenState();
}

class _AudioListScreenState extends State<AudioListScreen> {
  void marcarPredeterminado(int index) {
    setState(() {
      for (var audio in AudioService.audios) {
        audio.predeterminado = false;
      }

      AudioService.audios[index].predeterminado = true;
    });
  }

  void eliminarAudio(int index) {
    setState(() {
      AudioService.audios.removeAt(index);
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
            colors: [Color(0xFFFFF176), Color(0xFF8BC34A), Color(0xFF2E7D32)],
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
                child: ListView.builder(
                  itemCount: AudioService.audios.length,
                  itemBuilder: (context, index) {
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
                          backgroundColor:
                              AudioService.audios[index].predeterminado
                              ? Colors.amber
                              : Colors.green,

                          child: Icon(
                            AudioService.audios[index].predeterminado
                                ? Icons.star
                                : Icons.music_note,
                            color: Colors.white,
                          ),
                        ),

                        title: Text(
                          AudioService.audios[index].titulo,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AudioService.audios[index].descripcion),

                            if (AudioService.audios[index].predeterminado)
                              const Padding(
                                padding: EdgeInsets.only(top: 5),
                                child: Text(
                                  "⭐ Audio Predeterminado",
                                  style: TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.star, color: Colors.amber),
                              onPressed: () {
                                marcarPredeterminado(index);
                              },
                            ),

                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EditAudioScreen(
                                      audio: AudioService.audios[index],
                                    ),
                                  ),
                                );

                                setState(() {});
                              },
                            ),

                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                eliminarAudio(index);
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
