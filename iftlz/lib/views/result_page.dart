import 'package:flutter/material.dart';
import 'package:Iftlz/spotify_api/spotify_service.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';


class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  ResultPageState createState() => ResultPageState();
}

class ResultPageState extends State<ResultPage> {

  final SpotifyService spotifyService = SpotifyService();

  final String songTitle = '...DE BÂTARD';
  final String artistName = 'Laylow';
  String? coverAssetUrl;
  final String logoAssetPath = 'assets/logo.png'; // Ton logo ici

  @override
  void initState() {
    super.initState();
    fetchAlbumCover();
  }

  // Récupère l'image de l'album depuis l'API Spotify
  void fetchAlbumCover() async {
    final trackData = await spotifyService.getAlbumCoverForSpecifiedTrack(songTitle, artistName);

    if (trackData != null) {
      setState(() {
        coverAssetUrl = trackData;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background dégradé
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFBA3D2C), Color(0xFFFF9944)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Contenu de la page
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // Row avec Back Arrow et un espace pour centrer le logo
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Bouton de retour
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      // Spacer pour centrer le logo (optionnel)
                      const SizedBox(width: 50),
                    ],
                  ),
                ),

                // Logo plus petit
                Image.asset(
                  logoAssetPath,
                  width: 100,
                  height: 100,
                ),

                const SizedBox(height: 30),

                // Cover de la musique
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 1,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: coverAssetUrl == null
                      ? Center(
                    child: LoadingAnimationWidget.staggeredDotsWave(
                      color: Colors.white,
                      size: 100,
                    ),
                  )
                      : ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      coverAssetUrl!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Titre de la musique
                Text(
                  songTitle,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        blurRadius: 10.0,
                        color: Colors.black54,
                        offset: Offset(2.0, 2.0),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                // Nom de l'artiste
                Text(
                  artistName,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),

                const Spacer(),

                // Bouton "Rechercher à nouveau"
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
