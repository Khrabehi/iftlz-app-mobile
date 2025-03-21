import 'package:IFTLZ/connection/disconnect_in_api.dart';
import 'package:IFTLZ/views/AddSong.dart';
import 'package:IFTLZ/views/connection/sign_in_page.dart';
import 'package:flutter/material.dart';
import 'package:IFTLZ/model/global_object.dart';
import 'package:IFTLZ/model/global_account.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

late GlobalObject object;
late AccountGlobal account;

class HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    super.initState();
    object = Provider.of<GlobalObject>(context, listen: false);
    account = Provider.of<AccountGlobal>(context, listen: false);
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
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)], // Couleurs proches de ta maquette
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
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
                          _showAccountMenu(context);
                        },
                      ),
                    ],
                  ),
                  Spacer(),
                  // Logo de l'application
                  Center(
                    child: Image.asset(
                      'assets/logo.png', // Remplace par le chemin de ton logo
                      width: 400,
                      height: 400,
                    ),
                  ),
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
                    'Vous avez zappé ? Lancez une recherche !',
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

  void _showAccountMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(object.alreadyConnected ? Icons.logout : Icons.login, color: Colors.black),
                title: Text(object.alreadyConnected ? 'Se déconnecter' : 'Se connecter'),
                onTap: () {
                  if(object.alreadyConnected){
                    disconnectInApi(account.pseudo);
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const SignInScreen(signupInfo: "Connexion : "),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.history, color: Colors.black),
                title: Text('Historique'),
                onTap: () {
                  Navigator.pop(context);
                  // Action pour afficher l'historique
                  print('Historique');
                },
              ),
              ListTile(
                leading: Icon(Icons.library_music, color: Colors.black),
                title: Text('Ajouter musique'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const AddSongPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

}