import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'radio_screen.dart';
import 'login_screen.dart';
//pantalla de inicio 

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              Color(0xFFFFF176), // Amarillo vibrante
              Color(0xFF8BC34A), // Verde medio
              Color(0xFF2E7D32), // Verde oscuro profundo
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Column(
              children: [
                // 1. Icono de Administración (Arriba a la derecha)
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: IconButton(
                      icon: const Icon(Icons.account_circle, color: Colors.white, size: 38),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen())),
                    ),
                  ),
                ),

                // Espacio pequeño inicial
                const Spacer(flex: 1),

                // 2. Títulos Principales
                Text(
                  "UNIDAD EDUCATIVA BRASIL",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.montserrat(
                    fontSize: 22,
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Radio Online Brasil",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    fontSize: 36,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                // 3. LOGO (Más grande y sin bordes pesados)
                const Spacer(flex: 1), 
                Container(
                  height: 290, // Aumentado para protagonismo
                  width: 290,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        spreadRadius: 1,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/img/logo.png',
                      fit: BoxFit.cover, // Llena el círculo sin distorsión
                    ),
                  ),
                ),
                const Spacer(flex: 1),

                // 4. Slogan
                Text(
                  "“Educando y Comunicando”",
                  style: GoogleFonts.roboto(
                    fontSize: 19,
                    color: Colors.white.withOpacity(0.9),
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 40),

                // 5. Botón de Ingreso (Posicionado con armonía)
                SizedBox(
                  width: double.infinity,
                  height: 65,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2E7D32),
                      elevation: 10,
                      shadowColor: Colors.black45,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20), // Menos redondo, más moderno
                      ),
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RadioScreen())),
                    child: Text(
                      "INGRESAR AHORA",
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),

                // 6. El SEGRETO de la ARMONÍA:
                // Este Spacer con flex 2 empuja el botón hacia arriba, 
                // evitando que quede pegado al borde inferior.
                const Spacer(flex: 2), 
              ],
            ),
          ),
        ),
      ),
    );
  }
}