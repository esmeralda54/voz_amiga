class AdminUser {
  String id;
  String nombre;
  String segundoNombre;
  String apellidoPaterno;
  String apellidoMaterno;
  String ci;
  String telefono;
  String correo;
  String cargo;
  String usuario;
  String password;
  bool estado;
   AdminUser({
    this.id="",
    required this.nombre,
    required this.segundoNombre,
    required this.apellidoPaterno,
    required this.apellidoMaterno,
    required this.ci,
    required this.telefono,
    required this.correo,
    required this.cargo,
    required this.usuario,
    required this.password,
    this.estado=true,
   });
   Map<String, dynamic> toMap() {
    return {
    'nombre': nombre,
    'segundoNombre': segundoNombre,
    'apellidoPaterno': apellidoPaterno,
    'apellidoMaterno': apellidoMaterno,
    'ci': ci,
    'telefono': telefono,
    'correo': correo,
    'cargo': cargo,
    'usuario': usuario,
    'password': password,
    'estado': estado,
    };
}
factory AdminUser.fromMap(Map<String, dynamic> map, String id) {
    return AdminUser(
      id:id,
      nombre: map['nombre'] ?? '',
      segundoNombre: map['segundoNombre'] ?? '',
      apellidoPaterno: map['apellidoPaterno'] ?? '',
      apellidoMaterno: map['apellidoMaterno'] ?? '',
      ci: map['ci'] ?? '',
      telefono: map['telefono'] ?? '',
      correo: map['correo'] ?? '',
      cargo: map['cargo'] ?? '',
      usuario: map['usuario'] ?? '',
      password: map['password'] ?? '',
      estado: map['estado'] ?? true,
    );
  }
}