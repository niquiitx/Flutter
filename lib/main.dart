import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const CatalogoPeliculasScreen(),
    );
  }
}

//Ejercicio 1

class AsistenciaScreen extends StatefulWidget {
  const AsistenciaScreen({super.key});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  final String tituloEvento = "Evento de Ejemplo";
  int asistentesActuales = 0;

  void ingresarPersona() {
    setState(() {
      asistentesActuales += 1;
    });
  }

  void salirPersona() {
    setState(() {
      if (asistentesActuales > 0) {
        asistentesActuales -= 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contador de Asistencia"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tituloEvento,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const Text(
              "Asistentes actuales:",
              style: TextStyle(fontSize: 18, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Text(
              "$asistentesActuales",
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: ingresarPersona,
                  icon: const Icon(Icons.login),
                  label: const Text("Ingreso persona"),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: salirPersona,
                  icon: const Icon(Icons.logout),
                  label: const Text("Salió persona"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//Ejercicio 2

class SelectorColorFondoScreen extends StatefulWidget {
  const SelectorColorFondoScreen({super.key});

  @override
  State<SelectorColorFondoScreen> createState() =>
      _SelectorColorFondoScreenState();
}

class _SelectorColorFondoScreenState extends State<SelectorColorFondoScreen> {
  Color colorFondo = Colors.blue;

  void setColor(Color c) {
    setState(() {
      colorFondo = c;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Text(
                  'Mensaje en el centro',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 24.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () => setColor(Colors.blue),
                    child: const Text('Azul'),
                  ),
                  ElevatedButton(
                    onPressed: () => setColor(Colors.green),
                    child: const Text('Verde'),
                  ),
                  ElevatedButton(
                    onPressed: () => setColor(Colors.orange),
                    child: const Text('Naranja'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//Ejercicio 3
class RegistroTareasScreen extends StatefulWidget {
  const RegistroTareasScreen({super.key});

  @override
  State<RegistroTareasScreen> createState() => _RegistroTareasScreenState();
}

class _RegistroTareasScreenState extends State<RegistroTareasScreen> {
  final TextEditingController tareaController = TextEditingController();
  final List<String> tareas = [];

  @override
  void dispose() {
    tareaController.dispose();
    super.dispose();
  }

  void agregarTarea() {
    final String nueva = tareaController.text.trim();
    if (nueva.isEmpty) return; // No permitir tareas vacías

    setState(() {
      tareas.add(nueva);
    });

    tareaController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro rápido de tareas'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: tareaController,
              decoration: const InputDecoration(
                labelText: 'Escribe una tarea',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => agregarTarea(),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: agregarTarea,
                child: const Text('Agregar'),
              ),
            ),
            const SizedBox(height: 16),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tareas registradas:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: tareas.isEmpty
                  ? const Center(child: Text('No hay tareas todavía'))
                  : ListView.builder(
                      itemCount: tareas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: Text('${index + 1}'),
                            title: Text(tareas[index]),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

//Ejercicio 4
class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {
  int temperatura = 20;

  void subir() {
    setState(() {
      temperatura += 1;
    });
  }

  void bajar() {
    setState(() {
      temperatura -= 1;
    });
  }

  String mensajeTemperatura() {
    if (temperatura < 18) return 'Frío';
    if (temperatura <= 25) return 'Agradable';
    return 'Caluroso';
  }

  @override
  Widget build(BuildContext context) {
    final mensaje = mensajeTemperatura();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simulador de temperatura'),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Temperatura de la habitación',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              '$temperatura°C',
              style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'Estado: $mensaje',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: bajar,
                  icon: const Icon(Icons.remove),
                  label: const Text('-'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  onPressed: subir,
                  icon: const Icon(Icons.add),
                  label: const Text('+'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//Ejercicio 5
class CatalogoPeliculasScreen extends StatefulWidget {
  const CatalogoPeliculasScreen({super.key});

  @override
  State<CatalogoPeliculasScreen> createState() =>
      _CatalogoPeliculasScreenState();
}

class _CatalogoPeliculasScreenState extends State<CatalogoPeliculasScreen> {
  final List<String> peliculas = const [
    'Avatar',
    'Rapidos y Furiosos',
    'Titanic',
    'Spiderman',
    'Avengers',
  ];

  final List<bool> favoritas = List<bool>.filled(5, false);

  void toggleFavorita(int index) {
    setState(() {
      favoritas[index] = !favoritas[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Películas favoritas'),
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: peliculas.length,
        itemBuilder: (context, index) {
          final esFavorita = favoritas[index];

          return ListTile(
            title: Text(peliculas[index]),
            trailing: IconButton(
              onPressed: () => toggleFavorita(index),
              icon: Icon(
                esFavorita ? Icons.favorite : Icons.favorite_border,
                color: esFavorita ? Colors.red : Colors.grey,
              ),
            ),
          );
        },
      ),
    );
  }
}
