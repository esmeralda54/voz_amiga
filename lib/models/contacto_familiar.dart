class ContactoFamiliar {
  String nombre;
  String telefono;
  String parentesco;
  String correo;

  ContactoFamiliar({
    required this.nombre,
    required this.telefono,
    required this.parentesco,
    this.correo = "",
  });
}