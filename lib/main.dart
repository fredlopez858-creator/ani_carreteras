import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ani_carreteras/core/provider/session_provider.dart';
import 'package:ani_carreteras/core/res/app_colors.dart';
import 'package:ani_carreteras/auth/presentation/pages/login_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SessionProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ANI Carreteras',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Usamos AppColors.primary que definimos en el archivo de colores
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const LoginPage(),
    );
  }
}