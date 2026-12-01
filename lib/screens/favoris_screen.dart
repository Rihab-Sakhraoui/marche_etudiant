
import 'package:flutter/material.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key, required List<Map<String, dynamic>> favoris});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  final List<Map<String, dynamic>> favoris = [
    {
      'nom': 'Ordinateur HP',
      'prix': '850 DT',
      'image': 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853',
    },
    {
      'nom': 'Sac étudiant',
      'prix': '45 DT',
      'image': 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
    },
    {
      'nom': 'Casque Bluetooth',
      'prix': '60 DT',
      'image': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),

      appBar: AppBar(
        title: const Text(
          'Mes Favoris',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),

      body: favoris.isEmpty
          ? const Center(
        child: Text(
          'Aucun favori pour le moment',
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favoris.length,

        itemBuilder: (context, index) {
          final produit = favoris[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: ListTile(
              contentPadding: const EdgeInsets.all(10),

              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  produit['image'],
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),

              title: Text(
                produit['nom'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(
                produit['prix'],
                style: const TextStyle(
                  color: Color(0xFF6C63FF),
                  fontWeight: FontWeight.bold,
                ),
              ),

              trailing: IconButton(
                icon: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),

                onPressed: () {
                  setState(() {
                    favoris.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
