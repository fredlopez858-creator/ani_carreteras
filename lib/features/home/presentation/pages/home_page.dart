import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:ani_carreteras/shared_widgets/app_drawer.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBodyBehindAppBar: true, // Para que el header se vea integrado
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("ANI DIGITAL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
        actions: [
          // Indicador de Sincronización (Requerimiento 5.3.2)
          const Center(child: Text("SYNC OK ", style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.bold))),
          const Icon(Icons.cloud_done_rounded, color: Colors.greenAccent, size: 20),
          const SizedBox(width: 15),
        ],
      ),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. HEADER EMPRESARIAL (Recuperamos el diseño de impacto)
            _buildPremiumHeader(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 25),

                  // 2. INDICADORES DE DESEMPEÑO (KPIs del PDF)
                  const Text("Monitoreo de Indicadores", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      _buildKPICard("Operación", "94%", Icons.speed_rounded, Colors.blue),
                      const SizedBox(width: 15),
                      _buildKPICard("Mantenimiento", "88%", Icons.build_circle_rounded, AppColors.accent),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // 3. ACCIONES PRINCIPALES (Botones grandes y modernos)
                  const Text("Gestión de Fiscalización", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 15),
                  _buildActionButton(
                      context,
                      "NUEVA INCIDENCIA",
                      "Reporte con GPS y Evidencia Fotográfica",
                      Icons.add_a_photo_rounded,
                      AppColors.primary
                  ),
                  const SizedBox(height: 12),
                  _buildActionButton(
                      context,
                      "CATÁLOGO DE PROYECTOS",
                      "Consulta de cartera de infraestructura",
                      Icons.folder_shared_rounded,
                      Colors.blueGrey
                  ),

                  const SizedBox(height: 30),

                  // 4. ACTIVIDAD RECIENTE (Para rellenar y dar valor)
                  const Text("Últimos Reportes Enviados", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  const SizedBox(height: 15),
                  _buildRecentReport("Incidencia CA-9 Sur", "Km 34 - Obstrucción vial", "Hace 20 min"),
                  _buildRecentReport("Control Peaje P1", "Sincronizado correctamente", "Hace 1 hora"),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- COMPONENTES VISUALES ---

  Widget _buildPremiumHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(25, 100, 25, 40),
      decoration: const BoxDecoration(
        gradient: AppColors.logoGradient, // Usamos el gradiente del logo
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(50), bottomRight: Radius.circular(50)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Bienvenido,", style: TextStyle(color: Colors.white70, fontSize: 16)),
          const Text("Ing. Supervisor", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.accent, size: 30),
                const SizedBox(width: 15),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("PROYECTO ACTIVO", style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      Text("Autopista Escuintla - Puerto Quetzal", style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.white70),
              ],
            ),
          ),
        ],
      ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.2, end: 0),
    );
  }

  Widget _buildKPICard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15, offset: const Offset(0, 8))],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context, String title, String sub, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1)),
        subtitle: Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14),
      ),
    ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildRecentReport(String title, String desc, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        leading: const CircleAvatar(backgroundColor: Color(0xFFE3F2FD), child: Icon(Icons.description, color: AppColors.primary, size: 20)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(desc, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ),
    );
  }
}