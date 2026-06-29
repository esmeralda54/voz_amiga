class AdminUser {
  String usuario;
  String password;
  bool esPrincipal;
   AdminUser({
    required this.usuario,
    required this.password,
    this.esPrincipal=false,
   });
}