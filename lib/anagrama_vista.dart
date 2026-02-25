import 'package:flutter/material.dart';

class AnagramaVista extends StatefulWidget {
  const AnagramaVista({super.key});

  @override
  State<AnagramaVista> createState() => _AnagramaVistaState();
}

class _AnagramaVistaState extends State<AnagramaVista> {
  // Controladores para capturar el texto de los dos inputs
  final TextEditingController _controlador1 = TextEditingController();
  final TextEditingController _controlador2 = TextEditingController();

  // Variables de estado para el resultado
  String _resultado = "";
  bool? _esExitoso;

  // Lógica para verificar si dos palabras son anagramas
  void _verificarAnagrama() {
    // 1. Obtener textos desde los controladores
    String t1 = _controlador1.text;
    String t2 = _controlador2.text;

    // 4. Validar campos vacíos
    if (t1.isEmpty || t2.isEmpty) {
      setState(() {
        _resultado = "Por favor ingresa ambas palabras";
        _esExitoso = null;
      });
      return;
    }

    // 2. Convertir a minúsculas y 3. Eliminar espacios y caracteres especiales
    String limpia1 = t1.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');
    String limpia2 = t2.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');

    // 5. Convertir textos en listas de caracteres, 6. Ordenar y 7. Comparar
    List<String> lista1 = limpia1.split('');
    List<String> lista2 = limpia2.split('');
    
    lista1.sort();
    lista2.sort();

    String ordenada1 = lista1.join();
    String ordenada2 = lista2.join();

    // 8. Actualizar UI usando setState()
    setState(() {
      if (ordenada1 == ordenada2 && limpia1.isNotEmpty) {
        _esExitoso = true;
        _resultado = "¡Es un Anagrama!";
      } else {
        _esExitoso = false;
        _resultado = "No es un Anagrama";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verificador de Anagramas"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Primer campo de texto
            TextField(
              controller: _controlador1,
              decoration: const InputDecoration(
                labelText: "Ingresa la primera palabra",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.text_fields),
              ),
            ),
            const SizedBox(height: 20),
            // Segundo campo de texto
            TextField(
              controller: _controlador2,
              decoration: const InputDecoration(
                labelText: "Ingresa la segunda palabra",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.text_format),
              ),
            ),
            const SizedBox(height: 20),
            // Botón para verificar
            ElevatedButton.icon(
              onPressed: _verificarAnagrama,
              icon: const Icon(Icons.compare_arrows),
              label: const Text("Verificar Anagramas"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            const SizedBox(height: 30),
            // Texto para mostrar el resultado
            Text(
              _resultado,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _esExitoso == null
                    ? Colors.grey
                    : (_esExitoso! ? Colors.green : Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
