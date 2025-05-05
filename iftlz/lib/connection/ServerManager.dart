import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class ServerManager {
  final String _baseUrl = "http://srv-mafernande36.local.isima.fr:8000"; // Remplace par ton URL

  /// Envoie un fichier audio au serveur et retourne la réponse.
  Future<String> sendAudioFile(File audioFile) async {
    try {
      var uri = Uri.parse("$_baseUrl/songs/match");
      var request = http.MultipartRequest("POST", uri)
        ..files.add(await http.MultipartFile.fromPath('file', audioFile.path));

      var response = await request.send();
      if (response.statusCode == 200) {
        return await response.stream.bytesToString(); // Convertir en JSON si nécessaire
      } else {
        throw Exception("Erreur serveur: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur d'envoi du fichier: $e");
    }
  }
}
