
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

class ModifierProfilScreen extends StatefulWidget {
  const ModifierProfilScreen({super.key});

  @override
  State<ModifierProfilScreen> createState() =>
      _ModifierProfilScreenState();
}

class _ModifierProfilScreenState
    extends State<ModifierProfilScreen> {

  final Color green = const Color(0xFF527D6D);
  final Color background = const Color(0xFFF7F6F1);

  final user = FirebaseAuth.instance.currentUser;

  File? imageFile;

  late TextEditingController nomController;
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();

    nomController = TextEditingController(
      text: user?.displayName ?? '',
    );

    emailController = TextEditingController(
      text: user?.email ?? '',
    );
  }

  @override
  void dispose() {
    nomController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> choisirImage() async {
    final picker = ImagePicker();

    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null && mounted) {
      setState(() {
        imageFile = File(image.path);
      });
    }
  }


  Future<void> enregistrer() async {


    Future<void> enregistrer() async {
      if (nomController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Veuillez saisir votre nom'),
          ),
        );
        return;
      }

      try {
        if (user == null) {
          throw Exception('Utilisateur non connecté');
        }


        await user!.updateDisplayName(
          nomController.text.trim(),
        );

        if (imageFile != null) {
          final storageRef = FirebaseStorage.instance
              .ref()
              .child('profile_images')
              .child('${user!.uid}.jpg');

          await storageRef.putFile(imageFile!);

          final photoUrl = await storageRef.getDownloadURL();

          await user!.updatePhotoURL(photoUrl);
        }

        await user!.reload();

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profil modifié avec succès !'),
          ),
        );

        Navigator.pop(context, true);

      } catch (e) {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur : $e'),
          ),
        );
      }
    }


    try {
      await user?.updateDisplayName(
        nomController.text.trim(),
      );

      await user?.reload();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil modifié avec succès !'),
        ),
      );

      Navigator.pop(context, true);

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Erreur : $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final photoUrl = user?.photoURL;

    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        foregroundColor: green,
        title: const Text(
          'Modifier mon profil',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Column(
          children: [

            const SizedBox(height: 20),

            // PHOTO DE PROFIL
            GestureDetector(
              onTap: choisirImage,

              child: Stack(
                children: [

                  CircleAvatar(
                    radius: 65,
                    backgroundColor: const Color(0xFFE5EEE8),

                    backgroundImage: imageFile != null
                        ? FileImage(imageFile!)
                        : (photoUrl != null &&
                        photoUrl.isNotEmpty
                        ? NetworkImage(photoUrl)
                        : null) as ImageProvider?,

                    child: imageFile == null &&
                        (photoUrl == null ||
                            photoUrl.isEmpty)
                        ? Icon(
                      Icons.person,
                      size: 70,
                      color: green,
                    )
                        : null,
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,

                    child: CircleAvatar(
                      backgroundColor: green,
                      radius: 20,

                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Changer la photo',
              style: TextStyle(
                color: green,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 25),


            Text(
              'Informations personnelles',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: green,
              ),
            ),

            const SizedBox(height: 30),


            champ(
              'Nom et prénom',
              Icons.person_outline,
              nomController,
            ),

            const SizedBox(height: 20),

            champ(
              'Adresse email',
              Icons.email_outlined,
              emailController,
              readOnly: true,
            ),

            const SizedBox(height: 35),


            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: enregistrer,

                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                child: const Text(
                  'Enregistrer les modifications',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget champ(
      String titre,
      IconData icon,
      TextEditingController controller, {
        bool readOnly = false,
      }) {

    return TextField(
      controller: controller,
      readOnly: readOnly,

      decoration: InputDecoration(
        labelText: titre,

        prefixIcon: Icon(
          icon,
          color: green,
        ),

        filled: true,
        fillColor: Colors.white,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
