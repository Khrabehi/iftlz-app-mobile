import 'package:Iftlz/connection/hisotric_api.dart';
import 'package:Iftlz/model/histoery_item.dart';
import 'package:Iftlz/spotify_api/spotify_service.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  final String userId;

  const HistoryPage({Key? key, required this.userId}) : super(key: key);

  @override
  HistoryPageState createState() => HistoryPageState();
}

class HistoryPageState extends State<HistoryPage> {
  late Future<List<HistoryItem>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = HistoryService().fetchUserHistory(widget.userId);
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

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Historique',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Contenu dynamique scrollable
                Expanded(
                  child: FutureBuilder<List<HistoryItem>>(
                    future: _historyFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        );
                      } else if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            'Erreur : ${snapshot.error}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }

                      final history = snapshot.data ?? [];

                      if (history.isEmpty) {
                        return const Center(
                          child: Text(
                            "Aucun historique trouvé.",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          final item = history[index];
                          return _buildHistoryTile(
                            title: item.title,
                            artist: item.artist,
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<String?> fetchCover(String title, String artist) async {
    return await SpotifyService().getAlbumCoverForSpecifiedTrack(title, artist);
  }

  Widget _buildHistoryTile({
    required String title,
    required String artist,
  }) {
    return FutureBuilder<String?>(
      future: fetchCover(title, artist),
      builder: (context, snapshot) {
        Widget leading;

        if (snapshot.connectionState == ConnectionState.waiting) {
          leading = const SizedBox(
            width: 40,
            height: 40,
            child: CircularProgressIndicator(color: Colors.white),
          );
        } else if (snapshot.hasData && snapshot.data != null) {
          leading = ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              snapshot.data!,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.music_note, size: 40, color: Colors.white);
              },
            ),
          );
        } else {
          leading = const Icon(Icons.music_note, size: 40, color: Colors.white);
        }

        return Card(
          color: Colors.white.withOpacity(0.1),
          margin: const EdgeInsets.only(bottom: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 5,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            leading: leading,
            title: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              artist,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),
        );
      },
    );
  }
}
