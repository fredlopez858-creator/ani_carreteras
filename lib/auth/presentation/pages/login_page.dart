import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';
import 'package:ani_carreteras/features/home/presentation/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;

  void _onLogin() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage())
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. FONDO DE GRADIENTE SUPERIOR (Profundidad empresarial)
          Container(
            height: size.height * 0.45,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1A237E), Color(0xFF311B92)],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
            ),
          ),

          Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 2. EL LOGO (Con una sombra suave para que resalte)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Image.asset(
                      'assets/images/ani_logo.png',
                      height: 120,
                      fit: BoxFit.contain,
                    ),
                  ).animate().fadeIn(duration: 800.ms).moveY(begin: -20, end: 0),

                  const SizedBox(height: 30),

                  // 3. TARJETA DE LOGIN (Diseño Moderno/Enterprise)
                  Container(
                    width: size.width * 0.85,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Acceso al Portal",
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A237E),
                              letterSpacing: 0.5
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Ingrese sus credenciales autorizadas",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 35),

                        _buildInputField(label: "Usuario", icon: Icons.person_outline),
                        const SizedBox(height: 25),
                        _buildInputField(label: "Contraseña", icon: Icons.lock_outline, isPassword: true),

                        const SizedBox(height: 40),

                        // BOTÓN CON EL GRADIENTE DEL LOGO
                        _isLoading
                            ? const Center(child: CircularProgressIndicator(color: AppColors.primaryBlue))
                            : InkWell(
                          onTap: _onLogin,
                          child: Container(
                            height: 55,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                gradient: AppColors.logoGradient,
                                borderRadius: BorderRadius.circular(15),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primaryBlue.withOpacity(0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  )
                                ]
                            ),
                            child: const Center(
                              child: Text(
                                "INGRESAR",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 2,
                                    fontSize: 16
                                ),
                              ),
                            ),
                          ),
                        ).animate().fadeIn(delay: 400.ms),
                      ],
                    ),
                  ).animate().slideY(begin: 0.2, end: 0, duration: 600.ms, curve: Curves.easeOutCirc),

                  const SizedBox(height: 40),

                  // Detalle inferior (Barras del logo ANI)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 40, height: 4, color: AppColors.lightBlue),
                      const SizedBox(width: 5),
                      Container(width: 40, height: 4, color: Colors.grey.shade300),
                      const SizedBox(width: 5),
                      Container(width: 40, height: 4, color: AppColors.lightBlue),
                    ],
                  ).animate().fadeIn(delay: 1.seconds),

                  const SizedBox(height: 15),
                  const Text(
                    "Agencia Nacional de Infraestructura",
                    style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({required String label, required IconData icon, bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
        ),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.primaryBlue, size: 20),
            enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE0E0E0))),
            focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primaryBlue, width: 2)),
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ],
    );
  }
}