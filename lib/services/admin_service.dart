

import 'dart:convert';
import 'package:http/http.dart'as http;
import '../config/api.dart';

class AdminService {
  static Future<bool> iniciarSesion(String usuario, String password) async {
    final respuesta=await http.post(
      Uri.parse(
        "${Api.baseUrl}/administradores/login.php"
      ),
      body:{
        "usuario":usuario,
        "password":password
      },
    );
    if(respuesta.statusCode ==200){
      final datos =jsonDecode(respuesta.body);
      return datos["success"]==true;
    }
    return false;
    
  }

}