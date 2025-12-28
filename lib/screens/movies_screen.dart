import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'player_screen.dart';

class MoviesScreen extends StatelessWidget {
  final String genero;
  const MoviesScreen({super.key, required this.genero});

  @override
  Widget build(BuildContext context) {
    final DatabaseReference ref =
        FirebaseDatabase.instance.ref().child('movies');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Películas",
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
                  "No hay películas registradas",
                  style: TextStyle(color: Colors.white70),
                ),
              );
            }

            final Object? rawData = snapshot.data!.snapshot.value;

            // 🔐 Validación
            if (rawData is! Map) {
              return const Center(
                child: Text(
                  "Formato de datos inválido",
                  style: TextStyle(color: Colors.white70),
                ),
              );
            }

            final Map<dynamic, dynamic> data = rawData;

            // ✅ Filtrado por género
            final List<Map<dynamic, dynamic>> movies = data.values
                .where((m) => m['genero'] == genero)
                .map<Map<dynamic, dynamic>>(
                    (m) => Map<dynamic, dynamic>.from(m))
                .toList();

            if (movies.isEmpty) {
              return const Center(
                child: Text(
                  "No hay películas para este género",
                  style: TextStyle(color: Colors.white70),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: movies.length,
              itemBuilder: (context, index) {
                final movie = movies[index];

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
                        horizontal: 20, vertical: 10),
                    leading: const Icon(
                      Icons.play_circle_fill_rounded,
                      color: Colors.white,
                      size: 38,
                    ),
                    title: Text(
                      movie['titulo'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "Año: ${movie['anio']}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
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
                              PlayerScreen(url: movie['videoUrl']),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
