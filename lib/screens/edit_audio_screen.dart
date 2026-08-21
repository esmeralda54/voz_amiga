import 'package:flutter/material.dart';
import 'package:radio_educativa/models/audio.dart';

//parte donde se pueda editar las funciones del audio 


class EditAudioScreen extends StatefulWidget {
  final Audio audio;

  const EditAudioScreen({
    super.key,
    required this.audio,
  });

  @override
  State<EditAudioScreen> createState() =>
      _EditAudioScreenState();
}

class _EditAudioScreenState
    extends State<EditAudioScreen> {

  late TextEditingController tituloController;
  late TextEditingController descripcionController;

  @override
  void initState() {
    super.initState();

    tituloController =
        TextEditingController(
      text: widget.audio.titulo,
    );

    descripcionController =
        TextEditingController(
      text: widget.audio.descripcion,
    );
  }

  void guardarCambios() {

    setState(() {
      widget.audio.titulo =
          tituloController.text;

      widget.audio.descripcion =
          descripcionController.text;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Editar Audio"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: tituloController,
              decoration: const InputDecoration(
                labelText: "Título",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller:
                  descripcionController,
              decoration: const InputDecoration(
                labelText: "Descripción",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: guardarCambios,
              child: const Text(
                "Guardar Cambios",
              ),
            ),
          ],
        ),
      ),
    );
  }
}