import 'package:flutter/material.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Se quitó el 'const' de aquí para que acepte los colores del archivo core
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              gradient: AppColors.logoGradient, // Usamos el gradiente del logo para mayor valor visual
            ),
            accountName: const Text(
                "Unidad de Supervisión",
                style: TextStyle(fontWeight: FontWeight.bold)
            ),
            accountEmail: const Text("Rol: Fiscalizador de Campo"),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.engineering_rounded, color: AppColors.primaryBlue, size: 40),
            ),
          ),

          // Secciones basadas en el Requerimiento 5.3.1 del PDF
          ListTile(
            leading: const Icon(Icons.dashboard_customize_outlined),
            title: const Text("Panel de Indicadores (KPI)"),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.add_task_rounded),
            title: const Text("Levantamiento de Incidencias"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.map_outlined),
            title: const Text("Mapa de Proyectos ANI"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.cloud_sync_outlined),
            title: const Text("Sincronización Offline"),
            subtitle: const Text("Pendientes: 0", style: TextStyle(fontSize: 10)),
            onTap: () {},
          ),

          const Spacer(),
          const Divider(),

          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Cerrar Sesión", style: TextStyle(color: Colors.red)),
            onTap: () {},
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}