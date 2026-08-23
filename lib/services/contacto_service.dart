import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api.dart';

class ContactoService {
  static Future<bool> registrarContacto(
    String nombre,
    String telefono,
    String parentesco,
    String correo,
  ) async {
    final respuesta = await http.post(
      Uri.parse("${Api.baseUrl}/contactos/guardar_contacto.php"),
      body: {
        "nombre": nombre,
        "telefono": telefono,
        "parentesco": parentesco,
        "correo": correo,
      },
    );

    if (respuesta.statusCode == 200) {
      final datos = jsonDecode(respuesta.body);
      return datos["success"] == true;
    }
    return false;
  }
}