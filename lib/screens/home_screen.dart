import 'package:flutter/material.dart';

import 'details_produit_screen.dart';
import 'publier_annonce_screen.dart';
import 'favoris_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final Color green = const Color(0xFF557568);
  final Color beige = const Color(0xFFF7F5EF);


  final List<Map<String, dynamic>> favoris = [];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Ordinateur HP',
      'price': '650 DT',
      'category': 'Informatique',
      'icon': Icons.laptop_mac,
    },
    {
      'name': 'iPhone 11',
      'price': '750 DT',
      'category': 'Téléphonie',
      'icon': Icons.phone_iphone,
    },
    {
      'name': 'Livre de gestion',
      'price': '25 DT',
      'category': 'Livres',
      'icon': Icons.menu_book,
    },
    {
      'name': 'Casque Bluetooth',
      'price': '45 DT',
      'category': 'Accessoires',
      'icon': Icons.headphones,
    },
  ];

  bool isFavorite(Map<String, dynamic> product) {
    return favoris.any(
          (item) => item['name'] == product['name'],
    );
  }


  void toggleFavorite(Map<String, dynamic> product) {
    setState(() {
      if (isFavorite(product)) {
        favoris.removeWhere(
              (item) => item['name'] == product['name'],
        );
      } else {
        favoris.add(Map<String, dynamic>.from(product));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: beige,

      body: SafeArea(
        child: _buildPage(),
      ),

      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE3EDE6),
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) async {
          if (index == 1) {

            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FavorisScreen(
                  favoris: favoris,
                ),
              ),
            );


            setState(() {});
          } else if (index == 2) {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const PublierAnnonceScreen(),
              ),
            );
          } else {
            setState(() {
              selectedIndex = index;
            });
          }
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoris',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Vendre',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _buildPage() {
    if (selectedIndex != 0) {
      final titles = [
        'Accueil',
        'Mes favoris',
        'Publier une annonce',
        'Mon profil',
      ];

      return Center(
        child: Text(
          titles[selectedIndex],
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: green,
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              CircleAvatar(
                backgroundColor: green,
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 10),

              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Marché Étudiant',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Bienvenue dans votre marché !',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_none,
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          const Text(
            'Bonjour 👋',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Trouvez ce dont vous avez besoin.',
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              hintText: 'Rechercher un produit...',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Catégories',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 105,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _category(Icons.laptop, 'Informatique'),
                _category(Icons.phone_android, 'Téléphonie'),
                _category(Icons.menu_book, 'Livres'),
                _category(Icons.checkroom, 'Vêtements'),
              ],
            ),
          ),

          const SizedBox(height: 25),


          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Produits récents',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'Voir tout',
                style: TextStyle(
                  color: green,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: products.length,

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 13,
              mainAxisSpacing: 13,
              childAspectRatio: 0.85,
            ),

            itemBuilder: (context, index) {
              final product = products[index];
              final favorite = isFavorite(product);

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          Detailsproduitscreen(
                            title: product['name'],
                            price: product['price'],
                            description:
                            'Description du produit ${product['name']}',
                            imageUrl: '',
                            category: product['category'],
                          ),
                    ),
                  );
                },

                child: Container(
                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(18),
                  ),

                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color:
                                const Color(0xFFEFF2EC),
                                borderRadius:
                                BorderRadius.circular(13),
                              ),
                              child: Icon(
                                product['icon'],
                                size: 55,
                                color: green,
                              ),
                            ),

                            Positioned(
                              top: 5,
                              right: 5,
                              child: Container(
                                decoration:
                                const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),

                                child: IconButton(
                                  iconSize: 21,
                                  padding:
                                  const EdgeInsets.all(6),
                                  constraints:
                                  const BoxConstraints(),
                                  onPressed: () {
                                    toggleFavorite(product);
                                  },

                                  icon: Icon(
                                    favorite
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: favorite
                                        ? Colors.red
                                        : green,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 9),

                      Text(
                        product['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        product['category'],
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        product['price'],
                        style: TextStyle(
                          color: green,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _category(IconData icon, String title) {
    return Container(
      width: 85,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(9),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: green,
            size: 29,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
