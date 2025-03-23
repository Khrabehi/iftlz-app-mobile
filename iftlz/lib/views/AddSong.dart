import 'package:flutter/material.dart';

class AddSongPage extends StatefulWidget {
  const AddSongPage({Key? key}) : super(key: key);

  @override
  AddSongPageState createState() => AddSongPageState();
}


class AddSongPageState extends State<AddSongPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Extend pour couvrir le background
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)], // Couleurs proches de ta maquette
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Bouton retour
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 20),
                // Titre de la page
                const Center(
                  child: Text(
                    'Ajouter une musique',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Ajouter fichier audio
                const Text(
                  'Ajouter le fichier audio :',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    // Action de sélection du fichier
                  },
                  child: Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black,
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.upload,
                        color: Colors.black54,
                        size: 30,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                // Informations
                const Text(
                  'Informations :',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    decoration: TextDecoration.underline,
                  ),
                ),
                const SizedBox(height: 10),
                // Champs texte
                _buildTextField('Titre'),
                const SizedBox(height: 15),
                _buildTextField('Artiste'),
                const SizedBox(height: 15),
                _buildTextField('Album'),
                const SizedBox(height: 15),
                _buildTextField('etc...'),
                const Spacer(),
                // Bouton ajouter
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      // Action d'ajout
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFBA3D2C),
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 5,
                    ),
                    child: const Text(
                      'Ajouter',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
