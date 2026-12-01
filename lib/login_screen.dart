
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),

            child: Column(
              children: [

                const Icon(
                  Icons.shopping_bag_rounded,
                  size: 75,
                  color: Color(0xFF356AE6),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Marché étudiant',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF356AE6),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  isLogin
                      ? 'Bienvenue ! Connectez-vous'
                      : 'Créer votre compte',
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 30),

                if (!isLogin) ...[
                  buildField('Nom complet', Icons.person),
                  const SizedBox(height: 15),
                  buildField('Établissement', Icons.school),
                  const SizedBox(height: 15),
                  buildField('Téléphone', Icons.phone),
                  const SizedBox(height: 15),
                ],

                buildField('Adresse e-mail', Icons.email),

                const SizedBox(height: 15),

                buildField(
                  'Mot de passe',
                  Icons.lock,
                  password: true,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      if (isLogin) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomeScreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Inscription à connecter avec Firebase',
                            ),
                          ),
                        );
                      }
                    },



                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF356AE6),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: Text(
                      isLogin ? 'Se connecter' : 'S’inscrire',
                      style: const TextStyle(fontSize: 17),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                TextButton(
                  onPressed: () {
                    setState(() {
                      isLogin = !isLogin;
                    });
                  },

                  child: Text(
                    isLogin
                        ? 'Pas encore de compte ? S’inscrire'
                        : 'Déjà un compte ? Se connecter',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField(
      String label,
      IconData icon, {
        bool password = false,
      }) {
    return TextField(
      obscureText: password,

      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
