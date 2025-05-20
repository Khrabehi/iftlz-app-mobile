import 'dart:async';
import 'dart:io';
import 'package:Iftlz/connection/match_song_api.dart';
import 'package:Iftlz/connection/disconnect_in_api.dart';
import 'package:Iftlz/connection/init_connection.dart';
import 'package:Iftlz/views/add_song.dart';
import 'package:Iftlz/views/audio_player_page.dart';
import 'package:Iftlz/views/connection/sign_in_page.dart';
import 'package:Iftlz/views/history_page.dart';
import 'package:Iftlz/views/result_page.dart';
import 'package:flutter/material.dart';
import 'package:Iftlz/model/global_object.dart';
import 'package:Iftlz/model/global_account.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {

  bool _isSearching = false; // Animation toggle
  final double _buttonSize = 100.0; // Taille de base du bouton

  late AnimationController _animationController;
  late Animation<double> _breathingAnimation;
  late GlobalObject object;
  late AccountGlobal account;

  //Gestion du record
  final FlutterSoundRecorder _recorder = FlutterSoundRecorder();
  bool _isRecording = false;
  File? _audioFile;

  @override
  void initState() {
    super.initState();
    object = Provider.of<GlobalObject>(context, listen: false);
    account = Provider.of<AccountGlobal>(context, listen: false);
    if(!object.alreadyConnected){
      initConnection(account, object, context);
    }
    // Initialisation de l'animation controller
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1), // Durée d'un cycle
    )..addListener(() {
      setState(() {});
    });

    _breathingAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startRecording() async {
    // Demander les permissions pour le microphone et le stockage
    var micStatus = await Permission.microphone.request();

    if (micStatus != PermissionStatus.granted) {
      print("Permissions refusées !");
      return;
    }

    // Obtenir un chemin de fichier temporaire
    final tempDir = await getTemporaryDirectory();
    String filePath = "${tempDir.path}/recorded_audio.aac"; // Format AAC compatible

    _audioFile = File(filePath);

    try {
      // Lancer l'enregistrement
      await _recorder.openRecorder();
      await _recorder.startRecorder(
        toFile: filePath,
        codec: Codec.aacADTS,
      );

      setState(() {
        _isRecording = true;
        _animationController.repeat(reverse: true); // Lancer l'animation de respiration
      });

      // Arrêter après 10 secondes
      Future.delayed(const Duration(seconds: 10), () async {
        if (_isRecording) {
          await _recorder.stopRecorder();
          await _recorder.closeRecorder();
          _isRecording = false;

          setState(() {
            _animationController.stop(); // Arrêter l'animation
          });

          print("Enregistrement terminé: $filePath");

          if(mounted){
            AccountGlobal user = Provider.of<AccountGlobal>(context, listen: false);
            // Envoyer le fichier audio au serveur après l'enregistrement
            MatchSongService().sendAudioFile(_audioFile!, user).then((response) {
              print("Réponse du serveur: $response");

              // Naviguer vers la page des résultats
              if (mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ResultPage()),
                );
              }
            }).catchError((error) {
              print("Erreur: $error");
            });
          }
        }
      });
    } catch (e) {
      print("Erreur lors de l'enregistrement: $e");
      setState(() {
        _isSearching = false;
        Navigator.push(context, MaterialPageRoute(
          builder: (context) => AudioPlayerPage(filePath: filePath),
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Column(
                children: [
                  // Ligne d'icônes
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: Icon(Icons.settings, color: Colors.white),
                        onPressed: () {
                          _showAccountMenu(context, account);
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          object.alreadyConnected ? Icons.logout : Icons.account_circle,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          if (object.alreadyConnected) {
                            disconnectInApi(account.pseudo);
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInScreen(signupInfo: "Connexion : "),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const Spacer(),

                  // Logo de l'application
                  Center(
                    child: Image.asset(
                      'assets/logo.png',
                      width: screenWidth*0.8,
                    ),
                  ),

                  // Bouton stylisé avec une loupe + animation breathing
                  GestureDetector(
                    onTap: () {
                      _startRecording();
                      // Tu peux lancer ta logique de recherche ici
                    },
                    child: Transform.scale(
                      scale: _isSearching ? _breathingAnimation.value : 1.0,
                      child: Container(
                        width: _buttonSize,
                        height: _buttonSize,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black,
                              blurRadius: 10,
                              spreadRadius: 2,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.search,
                          color: Colors.black87,
                          size: 40,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Texte en dessous du bouton
                  const Text(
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

                  const Spacer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAccountMenu(BuildContext context, AccountGlobal account) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.history, color: Colors.black),
                title: const Text('Historique'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HistoryPage(userId: account.id),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.library_music, color: Colors.black),
                title: const Text('Ajouter musique'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddSongPage(),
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
