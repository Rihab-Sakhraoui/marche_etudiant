
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'modifier_profil_screen.dart';
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {

  final Color green = const Color(0xFF527D6D);
  final Color background = const Color(0xFFF7F6F1);

  final int annonces = 3;
  final int favoris = 5;
  final int reservations = 2;

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;
    final photoUrl = user?.photoURL;

    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: Column(
          children: [

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [


                    Row(
                      children: [

                        CircleAvatar(
                          radius: 32,
                          backgroundColor: green,
                          child: const Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),

                        const SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              const Text(
                                "Marché Étudiant",
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF202124),
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "Bienvenue dans votre marché !",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          Icons.notifications_none,
                          size: 30,
                          color: Colors.black87,
                        ),
                      ],
                    ),

                    const SizedBox(height: 35),

                    CircleAvatar(
                      radius: 80,
                      backgroundColor: const Color(0xFFE5EEE8),
                      backgroundImage:
                      photoUrl != null && photoUrl.isNotEmpty
                          ? NetworkImage(photoUrl)
                          : null,
                      child: photoUrl == null || photoUrl.isEmpty
                          ? Icon(
                        Icons.person,
                        size: 85,
                        color: green,
                      )
                          : null,
                    ),

                    const SizedBox(height: 35),


                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                      ),

                      child: Row(
                        children: [

                          _statItem(
                            Icons.shopping_bag_outlined,
                            "Mes annonces",
                            annonces,
                          ),

                          _verticalDivider(),

                          _statItem(
                            Icons.favorite_border,
                            "Mes favoris",
                            favoris,
                          ),

                          _verticalDivider(),

                          _statItem(
                            Icons.calendar_month_outlined,
                            "Mes réservations",
                            reservations,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),
                    _menuItem(
                      Icons.person,
                      "Modifier mon profil",
                          () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                            const ModifierProfilScreen(),
                          ),
                        );
                      },
                    ),

                    _menuItem(
                      Icons.verified_user,
                      "Mes commandes",
                          () {},
                    ),

                    _menuItem(
                      Icons.favorite,
                      "Mes favoris",
                          () {},
                    ),

                    _menuItem(
                      Icons.inventory_2,
                      "Mes annonces",
                          () {},
                    ),

                    _menuItem(
                      Icons.settings,
                      "Paramètres",
                          () {},
                    ),

                    _menuItem(
                      Icons.help,
                      "Aide & Support",
                          () {},
                    ),

                    _menuItem(
                      Icons.logout,
                      "Se déconnecter",
                          () async {
                        await FirebaseAuth.instance.signOut();

                        if (!mounted) return;

                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/login',
                              (route) => false,
                        );
                      },
                    ),

                  ],
                ),
              ),
            ),

            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(
                vertical: 12,
              ),

              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceAround,

                children: [

                  _bottomItem(
                    Icons.home_outlined,
                    "Accueil",
                    false,
                  ),

                  _bottomItem(
                    Icons.favorite_border,
                    "Favoris",
                    false,
                  ),

                  _bottomItem(
                    Icons.add_circle_outline,
                    "Vendre",
                    false,
                  ),

                  _bottomItem(
                    Icons.person,
                    "Profil",
                    true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _statItem(
      IconData icon,
      String title,
      int number,
      ) {
    return Expanded(
      child: Column(
        children: [

          Icon(
            icon,
            size: 30,
            color: green,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF555966),
            ),
          ),

          const SizedBox(height: 7),

          Text(
            number.toString(),
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 90,
      width: 1,
      color: Colors.grey.shade300,
    );
  }

  Widget _menuItem(
      IconData icon,
      String title,
      VoidCallback onTap,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 5,
        ),

        leading: Icon(
          icon,
          color: green,
          size: 32,
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF202124),
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right,
          color: Colors.black54,
          size: 28,
        ),

        onTap: onTap,
      ),
    );
  }

  // BOTTOM NAVIGATION ITEM
  Widget _bottomItem(
      IconData icon,
      String title,
      bool selected,
      ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 6,
          ),

          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFE5EFE9)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),

          child: Icon(
            icon,
            size: 27,
            color: selected
                ? green
                : const Color(0xFF454956),
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: selected
                ? FontWeight.bold
                : FontWeight.normal,
            color: selected
                ? green
                : const Color(0xFF454956),
          ),
        ),
      ],
    );
  }
}
