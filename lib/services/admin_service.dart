import '../models/admin_user.dart';

class AdminService {
  static List<AdminUser> administradores = [
    AdminUser(
      usuario: 'admin',
      password: '1234',
      esPrincipal: true,
    ),
  ];
}