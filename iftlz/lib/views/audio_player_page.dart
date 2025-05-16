import 'package:flutter/material.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'dart:io';
import 'dart:async';

/**
 * Page qui affiche le player du fichier que l'on vient d'enregistrer.
 * WARNING : CECI EST UNE PAGE DE TEST
 */
class AudioPlayerPage extends StatefulWidget {
  final String filePath;

  const AudioPlayerPage({super.key, required this.filePath});

  @override
  AudioPlayerPageState createState() => AudioPlayerPageState();
}

class AudioPlayerPageState extends State<AudioPlayerPage> {
  final FlutterSoundPlayer _audioPlayer = FlutterSoundPlayer();
  bool _isPlaying = false;
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    try {
      await _audioPlayer.openPlayer();
    } catch (e) {
      setState(() {
        _isError = true;
      });
      print("Erreur lors de l'initialisation du lecteur: $e");
    }
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await _audioPlayer.stopPlayer();
      setState(() {
        _isPlaying = false;
      });
    } else {
      try {
        if (!File(widget.filePath).existsSync()) {
          throw Exception("Fichier introuvable");
        }

        await _audioPlayer.startPlayer(fromURI: widget.filePath, whenFinished: () {
          setState(() {
            _isPlaying = false;
          });
        });

        setState(() {
          _isPlaying = true;
        });
      } catch (e) {
        setState(() {
          _isError = true;
        });
        print("Erreur lors de la lecture du fichier: $e");
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.closePlayer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
            child: Column(
              children: [
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 50),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                _isError
                    ? const Text(
                  "Erreur lors du chargement du fichier",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                )
                    : IconButton(
                  icon: Icon(
                    _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill,
                    color: Colors.white,
                    size: 80,
                  ),
                  onPressed: _togglePlay,
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 10,
                    ),
                    child: const Center(
                      child: Text(
                        'Rechercher à nouveau',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
