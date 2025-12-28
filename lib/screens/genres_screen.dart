import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'movies_screen.dart';

class GenresScreen extends StatelessWidget {
  const GenresScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final DatabaseReference ref =
        FirebaseDatabase.instance.ref().child("genres");

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Géneros",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF312E81),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1F1B2E),
              Color(0xFF312E81),
              Color(0xFF7C3AED),
            ],
          ),
        ),
        child: StreamBuilder<DatabaseEvent>(
          stream: ref.onValue,
          builder: (context, snapshot) {

            // ⏳ Cargando
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            // ❌ Sin datos
            if (!snapshot.hasData ||
                snapshot.data == null ||
                snapshot.data!.snapshot.value == null) {
              return const Center(
                child: Text(
                  "No hay géneros registrados",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              );
            }

            // 🔐 Validación de tipo
            final Object? rawData = snapshot.data!.snapshot.value;
            if (rawData is! Map) {
              return const Center(
                child: Text(
                  "Formato de datos incorrecto",
                  style: TextStyle(color: Colors.white70),
                ),
              );
            }

            final Map<dynamic, dynamic> data = rawData;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: data.entries.map((e) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFEC4899),
                        Color(0xFF7C3AED),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    leading: const Icon(
                      Icons.local_movies_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                    title: Text(
                      e.value["nombre"].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              MoviesScreen(genero: e.key.toString()),
                        ),
                      );
                    },
                  ),
                );
              }).toList(),
            );
          },
        ),
      ),
    );
  }
}
