import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:Iftlz/connection/ServerManager.dart';
import 'package:Iftlz/connection/disconnect_in_api.dart';
import 'package:Iftlz/connection/init_connection.dart';
import 'package:Iftlz/views/add_song.dart';
import 'package:Iftlz/views/connection/sign_in_page.dart';
import 'package:Iftlz/views/history_page.dart';
import 'package:Iftlz/views/result_page.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new/ffmpeg_kit_config.dart';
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
    var micStatus = await Permission.microphone.request();
    var storageStatus = await Permission.storage.request(); // Pour pouvoir écrire dans Download

    if (micStatus != PermissionStatus.granted) {
      print("Permissions refusées !");
      return;
    }

    final directory = Directory('/storage/emulated/0/Download');
    if (!(await directory.exists())) {
      await directory.create(recursive: true);
    }

    String aacPath = "${directory.path}/recorded_audio.aac";
    _audioFile = File(aacPath);

    try {
      await _recorder.openRecorder();
      await _recorder.startRecorder(
        toFile: aacPath,
        codec: Codec.aacADTS,
      );

      setState(() {
        _isRecording = true;
        _animationController.repeat(reverse: true);
      });

      Future.delayed(const Duration(seconds: 10), () async {
        if (_isRecording) {
          await _recorder.stopRecorder();
          await _recorder.closeRecorder();
          _isRecording = false;

          setState(() {
            _animationController.stop();
          });

          print("✅ Enregistrement terminé: $aacPath");
          print("📦 Taille fichier AAC: ${await File(aacPath).length()} octets");

          // Conversion MP3
          final mp3Path = "${directory.path}/converted_audio.mp3";
          final session = await FFmpegKit.execute(
              '-y -i "$aacPath" -codec:a libmp3lame -qscale:a 2 "$mp3Path"'
          );

          final returnCode = await session.getReturnCode();
          if (returnCode?.isValueSuccess() != true) {
            print("❌ Erreur de conversion FFmpeg");
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Erreur lors de la conversion en MP3")),
            );
            return;
          }

          print("🎵 Conversion réussie : $mp3Path");

          File mp3File = File(mp3Path);
          AccountGlobal user = Provider.of<AccountGlobal>(context, listen: false);

          // Envoi du fichier MP3
          ServerManager().sendAudioFile(mp3File, user).then((responseBody) {
            print("📨 Réponse du serveur: $responseBody");

            try {
              final data = jsonDecode(responseBody);
              final String title = data['title'];
              final String artist = data['artist'];

              if (mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultPage(
                      songTitle: title,
                      artistName: artist,
                    ),
                  ),
                );
              }
            } catch (e) {
              print("❗ Erreur JSON: $e");
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Erreur de lecture des données.")),
              );
            }
          }).catchError((error) {
            print("❗ Erreur envoi: $error");
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Erreur : $error")),
            );
          });
        }
      });
    } catch (e) {
      print("❗ Erreur d'enregistrement: $e");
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
                          _showAccountMenu(context);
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

  void _showAccountMenu(BuildContext context) {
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
                      builder: (context) => const HistoryPage(),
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
