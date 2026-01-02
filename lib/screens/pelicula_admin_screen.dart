import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class PeliculaAdminScreen extends StatefulWidget {
  final String generoId;
  final String generoNombre;

  const PeliculaAdminScreen({
    super.key,
    required this.generoId,
    required this.generoNombre,
  });

  @override
  State<PeliculaAdminScreen> createState() =>
      _PeliculaAdminScreenState();
}

class _PeliculaAdminScreenState extends State<PeliculaAdminScreen> {
  final DatabaseReference ref =
      FirebaseDatabase.instance.ref().child("movies");

  final tituloCtrl = TextEditingController();
  final anioCtrl = TextEditingController();
  final urlCtrl = TextEditingController();

  void agregarPelicula() {
    if (tituloCtrl.text.isEmpty ||
        anioCtrl.text.isEmpty ||
        urlCtrl.text.isEmpty) return;

    ref.push().set({
      "titulo": tituloCtrl.text.trim(),
      "anio": anioCtrl.text.trim(),
      "genero": widget.generoNombre,
      "videoUrl": urlCtrl.text.trim(),
    });

    tituloCtrl.clear();
    anioCtrl.clear();
    urlCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Películas - ${widget.generoNombre}"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: tituloCtrl,
              decoration:
                  const InputDecoration(labelText: "Título"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: anioCtrl,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Año"),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: urlCtrl,
              decoration: const InputDecoration(
                  labelText: "URL del video"),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: agregarPelicula,
              child: const Text("Agregar Película"),
            ),
          ],
        ),
      ),
    );
  }
}
