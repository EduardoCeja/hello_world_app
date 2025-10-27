// Importa el paquete principal de Flutter que contiene los widgets de Material Design
import 'package:flutter/material.dart';

// Función principal (entry point) de toda app Flutter
void main() {
  runApp(const MyApp());
}

// Clase principal de la aplicación (widget raíz)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta el banner "Debug"
      title: 'Welcome to Flutter',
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
      appBar: AppBar(
        title: const Text('Welcome to Flutter'),
      ),

      // El cuerpo contendrá una combinación de Row, Column, Stack y Container
      body: Center(
        // Center centrará toda la columna en la pantalla
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centra verticalmente
          children: [
            // ===== TEXT =====
            const Text(
              'Hello World', // Texto simple
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20), // Espacio vertical

            // ===== ROW =====
            Row(
              mainAxisAlignment: MainAxisAlignment.center, // Centra horizontalmente
              children: const [
                Icon(Icons.star, color: Colors.amber),
                SizedBox(width: 10),
                Text('Este es un Row con íconos y texto'),
                SizedBox(width: 10),
                Icon(Icons.favorite, color: Colors.red),
              ],
            ),

            const SizedBox(height: 20),

            // ===== CONTAINER =====
            Container(
              width: 200,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Soy un Container',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            const SizedBox(height: 20),

            // ===== STACK =====
            Stack(
              alignment: Alignment.center,
              children: [
                // Fondo: contenedor cuadrado
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                // Elemento encima
                const Icon(
                  Icons.flutter_dash,
                  size: 60,
                  color: Colors.white,
                ),
                // Texto superpuesto en la parte inferior
                const Positioned(
                  bottom: 5,
                  child: Text(
                    'Stack Widget',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
