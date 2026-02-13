import 'package:flutter/material.dart';

void main() => runApp(const BakeryApp());

class BakeryApp extends StatelessWidget {
  const BakeryApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tema Dark Coquette Kawaii
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFB5838D), // Rosa empolvado
        scaffoldBackgroundColor: const Color(0xFF2E2525), // Carbón oscuro/marrón
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB5838D),
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(
              color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        cardColor: const Color(0xFF4B3F3F), // Fondo de tarjeta oscuro
        iconTheme: const IconThemeData(color: Color(0xFFF7D9E3)), // Rosa suave para iconos
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFFFF0F5)), // Blanco roto/rosa suave para el texto
          titleLarge: TextStyle(color: Color(0xFFFFF0F5), fontWeight: FontWeight.bold),
        ),
      ),
      home: const PastriesScreen(),
    );
  }
}

class PastriesScreen extends StatelessWidget {
  const PastriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fresh Tarts Bakery"),
        leading: const Icon(Icons.cake),
        actions: [
          IconButton(
            icon: const Icon(Icons.icecream, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.palette, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.format_list_numbered, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _crearTarjeta(
            context,
            "Yaretzi Tagle",
            "Chef especialista",
            Icons.spa_outlined, // Icono de flor/coquette
          ),
          _crearTarjeta(
            context,
            "Cupcake Vainilla",
            "Con frosting de crema pura",
            Icons.brunch_dining_outlined, // Icono de cupcake
          ),
          _crearTarjeta(
            context,
            "Cheesecake",
            "Frutos rojos seleccionados",
            Icons.cake_outlined, // Icono de pastel
          ),
          _crearTarjeta(
            context,
            "Macarons",
            "Directo desde Francia",
            Icons.album_outlined, // Icono que se asemeja a un macaron
          ),
        ],
      ),
    );
  }

  Widget _crearTarjeta(
      BuildContext context, String titulo, String subtitulo, IconData iconData) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(15),
        leading: Icon(
          iconData,
          size: 40,
          color: Theme.of(context).iconTheme.color,
        ),
        title: Text(
          titulo,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        subtitle: Text(
          subtitulo,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        trailing: Icon(
          Icons.favorite_border,
          color: Theme.of(context).iconTheme.color,
        ),
      ),
    );
  }
}
