class Audio {
  String titulo;
  String descripcion;
  String archivo;
  bool predeterminado;

  Audio({
    required this.titulo,
    required this.descripcion,
    required this.archivo,
    this.predeterminado = false,
  });
}