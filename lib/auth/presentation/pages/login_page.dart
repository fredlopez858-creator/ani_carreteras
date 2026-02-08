import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';
import 'package:ani_carreteras/features/home/presentation/pages/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // 1. Controladores y Variables de Estado
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _rememberMe = false; // Inicializado para evitar el error 'value != null'

  // 2. Lógica de Ingreso (Maqueta estática)
  void _performLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulación de validación institucional
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    }
  }

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Obtenemos dimensiones para hacerla 100% responsiva
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [

          // --- FONDO: HEADER GEOMÉTRICO ---
          Container(
            height: size.height * 0.35,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: AppColors.logoGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(60),
                bottomRight: Radius.circular(60),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 15,
                  offset: Offset(0, 5),
                )
              ],
            ),
          ).animate().slideY(
            begin: -0.5,
            end: 0,
            duration: 600.ms,
            curve: Curves.easeOutCirc,
          ),

          // --- CONTENIDO PRINCIPAL ---
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: size.height * 0.05),

                    // LOGO FLOTANTE
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        'assets/images/ani_logo.png',
                        height: size.height * 0.1, // Responsivo al alto del móvil
                        fit: BoxFit.contain,
                      ),
                    ).animate().scale(
                      delay: 400.ms,
                      duration: 500.ms,
                      curve: Curves.easeOutBack,
                    ),

                    const SizedBox(height: 25),

                    // TÍTULOS INSTITUCIONALES
                    const Text(
                      "ANI CARRETERAS",
                      style: TextStyle(
                        color: AppColors.primaryBlue,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.5,
                      ),
                    ).animate().fadeIn(delay: 500.ms),

                    const Text(
                      "Portal de Fiscalización Digital",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ).animate().fadeIn(delay: 600.ms),

                    const SizedBox(height: 40),

                    // --- FORMULARIO ---
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _buildStylishInput(
                            controller: _userController,
                            label: "Usuario Institucional",
                            icon: Icons.person_outline_rounded,
                          ).animate().slideX(begin: -0.1, end: 0, delay: 600.ms),

                          const SizedBox(height: 20),

                          _buildStylishInput(
                            controller: _passwordController,
                            label: "Contraseña",
                            icon: Icons.lock_outline_rounded,
                            isPassword: true,
                            obscureText: _obscurePassword,
                            onToggleVisibility: () =>
                                setState(() => _obscurePassword = !_obscurePassword),
                          ).animate().slideX(begin: 0.1, end: 0, delay: 700.ms),

                          const SizedBox(height: 15),

                          // CHECKBOX RECORDAR (Corregido)
                          Row(
                            children: [
                              Checkbox(
                                value: _rememberMe,
                                activeColor: AppColors.primaryBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                onChanged: (value) {
                                  setState(() {
                                    _rememberMe = value ?? false;
                                  });
                                },
                              ),
                              const Text(
                                "Recordar mis credenciales",
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                            ],
                          ).animate().fadeIn(delay: 800.ms),
                        ],
                      ),
                    ),

                    const SizedBox(height: 35),

                    // --- BOTÓN DE INGRESO ---
                    _isLoading
                        ? const CircularProgressIndicator(color: AppColors.primaryBlue)
                        : SizedBox(
                      width: double.infinity,
                      height: 58,
                      child: ElevatedButton(
                        onPressed: _performLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: Colors.white,
                          elevation: 8,
                          shadowColor: AppColors.primaryBlue.withOpacity(0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "INGRESAR AL SISTEMA",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ).animate().scale(delay: 900.ms),

                    const SizedBox(height: 30),
                    const Text(
                      "© 2026 Agencia Nacional de Infraestructura",
                      style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      "Guatemala, Centro América",
                      style: TextStyle(color: Colors.grey, fontSize: 10),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET PARA LOS INPUTS ESTILIZADOS
  Widget _buildStylishInput({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    bool obscureText = false,
    VoidCallback? onToggleVisibility,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w500),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          floatingLabelStyle: const TextStyle(
            color: AppColors.primaryBlue,
            fontWeight: FontWeight.bold,
          ),
          prefixIcon: Icon(icon, color: AppColors.primaryBlue, size: 22),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              obscureText
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: Colors.grey,
            ),
            onPressed: onToggleVisibility,
          )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding:   const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        ),
        validator: (value) =>
        (value == null || value.isEmpty) ? 'Campo requerido' : null,
      ),
    );
  }
}