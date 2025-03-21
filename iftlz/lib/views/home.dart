import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // On met extendBodyBehindAppBar à true si on veut que l'image de fond soit full screen
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Image de fond
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/background.jpg'), // Chemin de ton image de fond
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Contenu de la page avec des marges internes
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                children: [
                  // Ligne du haut avec les icônes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(Icons.settings, color: Colors.white),
                        onPressed: () {
                          // Action pour ouvrir les réglages
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.account_circle, color: Colors.white),
                        onPressed: () {
                          // Action pour ouvrir le profil
                        },
                      ),
                    ],
                  ),
                  Spacer(),
                  // Logo de l'application
                  Center(
                    child: Image.asset(
                      'assets/logo.png', // Remplace par le chemin de ton logo
                      width: 150,
                      height: 150,
                    ),
                  ),
                  SizedBox(height: 40),
                  // Bouton stylisé avec une loupe
                  ElevatedButton(
                    onPressed: () {
                      // Action à déclencher
                    },
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(30),
                      backgroundColor: Colors.white, // Couleur du bouton
                      shadowColor: Colors.black,
                      elevation: 10,
                    ),
                    child: Icon(
                      Icons.search, // Ou Icons.search si tu préfères
                      color: Colors.black87,
                      size: 40,
                    ),
                  ),
                  SizedBox(height: 20),
                  // Petit texte en dessous du bouton
                  Text(
                    'Appuyez pour écouter et identifier',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: Colors.black87,
                          offset: Offset(2.0, 2.0),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}