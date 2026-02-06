import 'package:flutter/material.dart';

class SessionProvider with ChangeNotifier {
  // Datos estáticos para la demo del cliente
  bool get isLoggedIn => true;
  String get userName => "Ing. Administrador";
  String get userRole => "Supervisor ANI";

  void logout() {
    notifyListeners();
  }
}