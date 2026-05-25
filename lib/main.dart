import 'package:flutter/material.dart';

void main() {
  runApp(const Aplicacion());
}

// ================= APP =================
class Aplicacion extends StatelessWidget {
  const Aplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Inicio(),
    );
  }
}

// ================= MENÚ =================
class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Actividades Flutter")),
      body: ListView(
        children: [
          botonMenu(context, "Actividad 1", const Actividad1()),
          botonMenu(context, "Actividad 2", const Actividad2()),
          botonMenu(context, "Actividad 3", const Actividad3()),
          botonMenu(context, "Actividad 4", const Actividad4()),
          botonMenu(context, "Actividad 5", const Actividad5()),
        ],
      ),
    );
  }

  Widget botonMenu(BuildContext context, String texto, Widget pantalla) {
    return Card(
      child: ListTile(
        title: Text(texto),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => pantalla),
          );
        },
      ),
    );
  }
}

//////////////////////////////////////////////////////////
// ✅ ACTIVIDAD 1
//////////////////////////////////////////////////////////

class Actividad1 extends StatelessWidget {
  const Actividad1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mundo Deportivo")),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Icon(Icons.sports_soccer, size: 100, color: Colors.orange),
          const Text(
            "Bienvenido al deporte",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Descubre diferentes disciplinas deportivas y mejora tu salud.",
              textAlign: TextAlign.center,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Card(
                color: Colors.red,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Icon(Icons.sports_basketball,
                          color: Colors.white),
                      Text(
                        "Baloncesto",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                color: Colors.blue,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Icon(Icons.pool, color: Colors.white),
                      Text(
                        "Natación",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                color: Colors.green,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Icon(Icons.directions_bike,
                          color: Colors.white),
                      Text(
                        "Ciclismo",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////
// ✅ ACTIVIDAD 2
//////////////////////////////////////////////////////////

class Actividad2 extends StatelessWidget {
  const Actividad2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Rutina Diaria")),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            tarea("6:00", "Despertar", "Prepararse para el día",
                Icons.alarm),
            tarea("7:00", "Desayuno", "Comer saludable",
                Icons.breakfast_dining),
            tarea("9:00", "Estudio", "Repasar actividades",
                Icons.menu_book),
            tarea("12:00", "Almuerzo", "Tiempo de descanso",
                Icons.lunch_dining),
            tarea("2:00", "Ejercicio", "Entrenamiento físico",
                Icons.fitness_center),
            tarea("5:00", "Lectura", "Leer un libro",
                Icons.auto_stories),
            tarea("8:00", "Dormir", "Descanso nocturno",
                Icons.nightlight_round),
          ],
        ),
      ),
    );
  }
}

class tarea extends StatelessWidget {
  final String hora, titulo, detalle;
  final IconData icono;

  const tarea(this.hora, this.titulo, this.detalle, this.icono,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icono),
        title: Text("$hora - $titulo"),
        subtitle: Text(detalle),
      ),
    );
  }
}

//////////////////////////////////////////////////////////
// ✅ ACTIVIDAD 3
//////////////////////////////////////////////////////////

class Actividad3 extends StatelessWidget {
  const Actividad3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reglas del gimnasio")),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Normas importantes",
              style: TextStyle(fontSize: 18),
            ),
          ),
          regla(Icons.clean_hands, "Higiene",
              "Limpiar las máquinas después de usarlas"),
          regla(Icons.people, "Respeto",
              "Compartir los espacios"),
          regla(Icons.volume_off, "Silencio",
              "Evitar ruidos excesivos"),
          regla(Icons.timer, "Tiempo",
              "No ocupar máquinas demasiado tiempo"),
          regla(Icons.water_drop, "Hidratación",
              "Tomar suficiente agua"),
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.orange.shade100,
            child: const Text("Cumple las reglas y disfruta"),
          )
        ],
      ),
    );
  }
}

Widget regla(IconData icono, String titulo, String descripcion) {
  return Card(
    child: ListTile(
      leading: Icon(icono),
      title: Text(titulo),
      subtitle: Text(descripcion),
    ),
  );
}

//////////////////////////////////////////////////////////
// ✅ ACTIVIDAD 4
//////////////////////////////////////////////////////////

class Actividad4 extends StatelessWidget {
  const Actividad4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Factura Cafetería")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: const [
            Text(
              "Cafetería Central",
              style: TextStyle(fontSize: 22),
            ),
            Card(
              child: ListTile(
                title: Text("Hamburguesa"),
                trailing: Text("\$18.000"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Limonada"),
                trailing: Text("\$7.000"),
              ),
            ),
            Card(
              child: ListTile(
                title: Text("Papas Francesas"),
                trailing: Text("\$9.000"),
              ),
            ),
            SizedBox(height: 10),
            Text("Subtotal: \$34.000"),
            Text("Servicio: \$3.000"),
            Text("Total: \$37.000"),
            Card(
              color: Colors.teal,
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "Pedido preparado correctamente",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////
// ✅ ACTIVIDAD 5
//////////////////////////////////////////////////////////

class Actividad5 extends StatelessWidget {
  const Actividad5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consejos de Salud")),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            Icon(Icons.favorite, size: 100, color: Colors.red),
            Text("Cuida tu bienestar"),
            consejo("Dormir mínimo 8 horas"),
            consejo("Consumir frutas y verduras"),
            consejo("Realizar actividad física"),
            consejo("Tomar suficiente agua"),
            consejo("Evitar el estrés"),
            consejo("Mantener chequeos médicos"),
          ],
        ),
      ),
    );
  }
}

class consejo extends StatelessWidget {
  final String texto;

  const consejo(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.health_and_safety),
        title: Text(texto),
      ),
    );
  }
}