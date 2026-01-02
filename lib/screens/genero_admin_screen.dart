import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'pelicula_admin_screen.dart';

class GeneroAdminScreen extends StatefulWidget {
  const GeneroAdminScreen({super.key});

  @override
  State<GeneroAdminScreen> createState() => _GeneroAdminScreenState();
}

class _GeneroAdminScreenState extends State<GeneroAdminScreen> {
  final DatabaseReference ref =
      FirebaseDatabase.instance.ref().child("genres");

  final TextEditingController generoCtrl = TextEditingController();

  void agregarGenero() {
    if (generoCtrl.text.isEmpty) return;

    ref.push().set({
      "nombre": generoCtrl.text.trim(),
    });

    generoCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ADMIN - Géneros"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: generoCtrl,
                    decoration: const InputDecoration(
                      labelText: "Nuevo género",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: agregarGenero,
                  child: const Icon(Icons.add),
                )
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<DatabaseEvent>(
              stream: ref.onValue,
              builder: (context, snapshot) {
                if (!snapshot.hasData ||
                    snapshot.data!.snapshot.value == null) {
                  return const Center(child: Text("Sin géneros"));
                }

                final Map data =
                    snapshot.data!.snapshot.value as Map;

                return ListView(
                  children: data.entries.map<Widget>((e) {
                    return ListTile(
                      title: Text(e.value["nombre"]),
                      trailing: IconButton(
                        icon: const Icon(Icons.movie),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => PeliculaAdminScreen(
                                generoId: e.key,
                                generoNombre: e.value["nombre"],
                              ),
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
        ],
      ),
    );
  }
}
