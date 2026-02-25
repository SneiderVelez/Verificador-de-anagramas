import 'package:flutter/material.dart';
import 'package:verificador_de_anagramas/anagrama_vista.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verificador de Anagramas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Configuración del tema solicitada: basado en DeepPurple
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Carga de la vista principal que se creará en la Fase 2
      home: const AnagramaVista(),
    );
  }
}
