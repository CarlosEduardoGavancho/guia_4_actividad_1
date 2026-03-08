import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppImagenes());
}

class MiAppImagenes extends StatelessWidget {
  const MiAppImagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 1 - Imágenes',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const PantallaImagenes(),
    );
  }
}

class PantallaImagenes extends StatelessWidget {
  const PantallaImagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Imagen Local y de Web'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Título para imagen local
            const Text(
              'Imagen Local: perrito.jpeg',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            // Imagen desde archivo local (assets) - ¡USANDO TU IMAGEN!
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blue, width: 3),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/imagenes/flor.webp',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error, color: Colors.red, size: 50),
                          Text('Error: $error'),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const Divider(height: 30, thickness: 2, indent: 50, endIndent: 50),
            
            // Título para imagen web
            const Text(
              'Imagen desde Web',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            
            // Imagen desde URL
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 3),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://picsum.photos/200/200?random=1',
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Text('Error al cargar imagen'),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}