// Importa el paquete principal de Flutter que contiene los widgets de Material Design
import 'package:flutter/material.dart';

// Función principal (entry point) de toda app Flutter
// 'runApp()' inicializa la aplicación y muestra el widget indicado (MyApp)
void main() {
  runApp(const MyApp());
}

// Clase principal de la aplicación, que extiende StatelessWidget
// StatelessWidget se usa porque no tiene estado mutable (no cambia dinámicamente)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

// Método build: construye el árbol de widgets que forman la interfaz
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Quita el banner de modo debug en la esquina superior derecha
      debugShowCheckedModeBanner: false,
      // Título de la aplicación (visible en la multitarea o web)
      title: 'Welcome to Flutter',
      // Define cuál será la pantalla principal al iniciar la app
      home: const HomePage(),
    );
  }
}
// Clase HomePage: representa la pantalla principal de la app
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold crea la estructura básica visual de Material Design
      // Incluye AppBar, Body, FloatingActionButton, Drawer, etc.


      // AppBar: barra superior de la pantalla  
      appBar: AppBar(
        // Texto que aparecerá en la barra superior
        title: const Text('Welcome to Flutter'),
      ),
      // Body: contenido principal de la pantalla
      body: const Center(
        // Center centra su hijo (en este caso un texto) tanto vertical como horizontalmente
        child: Text(
          // Texto que se mostrará en el centro de la pantalla
          'Hello World',
          // Define estilo: tamaño de fuente de 24 píxeles
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
