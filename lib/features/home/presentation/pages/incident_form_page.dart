import 'package:flutter/material.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';

class IncidentFormPage extends StatelessWidget {
  const IncidentFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nuevo Reporte"), backgroundColor: AppColors.primaryBlue, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFieldLabel("Proyecto Relacionado"),
            _buildMockDropdown("Autopista Escuintla - Puerto Quetzal"),
            const SizedBox(height: 20),

            _buildFieldLabel("Indicador de Desempeño / Condición Mínima"),
            _buildMockDropdown("ID-04: Estado de Pavimento y Bacheo"),
            const SizedBox(height: 20),

            _buildFieldLabel("Descripción de la Supervisión"),
            const TextField(maxLines: 3, decoration: InputDecoration(border: OutlineInputBorder(), hintText: "Detalle el hallazgo...")),
            const SizedBox(height: 20),

            _buildFieldLabel("Evidencia Fotográfica (Mínimo 1)"),
            Container(
              height: 120, width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.grey)),
              child: const Icon(Icons.add_a_photo, size: 40, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            _buildFieldLabel("Georreferenciación (GPS)"),
            const ListTile(
              tileColor: Color(0xFFE3F2FD),
              leading: Icon(Icons.location_on, color: AppColors.primaryBlue),
              title: Text("Lat: 14.2134, Long: -90.7845", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              subtitle: Text("Precisión: 3 metros", style: TextStyle(fontSize: 11)),
            ),

            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primaryBlue),
                child: const Text("GUARDAR REPORTE (MODO OFFLINE)", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String text) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)));

  Widget _buildMockDropdown(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
    decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(5)),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(text, style: const TextStyle(fontSize: 13)), const Icon(Icons.arrow_drop_down)]),
  );
}