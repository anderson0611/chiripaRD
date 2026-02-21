import 'package:flutter/material.dart';

class BuscarTrabajoScreen extends StatelessWidget {
  const BuscarTrabajoScreen({super.key});

  // Datos de prueba (trabajadores falsos)
  final List<Map<String, dynamic>> trabajadores = const [
    {
      'nombre': 'Juan Pérez',
      'oficio': 'Plomero',
      'zona': 'Boca Chica',
      'rating': 4.5,
    },
    {
      'nombre': 'María Gómez',
      'oficio': 'Niñera',
      'zona': 'Los Mina',
      'rating': 5.0,
    },
    {
      'nombre': 'Pedro Rodríguez',
      'oficio': 'Electricista',
      'zona': 'Santo Domingo Este',
      'rating': 4.0,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar Trabajo'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trabajadores.length,
        itemBuilder: (context, index) {
          final trabajador = trabajadores[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    trabajador['nombre'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),

                  Text(
                    '${trabajador['oficio']} • ${trabajador['zona']}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 5),
                      Text(trabajador['rating'].toString()),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () {
                          // luego conectaremos WhatsApp
                        },
                        icon: const Icon(Icons.chat),
                        label: const Text('Contactar'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}