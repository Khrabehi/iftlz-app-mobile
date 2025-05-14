import 'dart:io';
import 'package:Iftlz/model/global_account.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:Iftlz/reusable_widget/method/cookie_managing.dart';


class ServerManager {
  final String _baseUrl = "https://iftlzaudio.hodindorian.com"; // Remplace par ton URL

  /// Envoie un fichier audio au serveur et retourne la réponse.
  Future<String> sendAudioFile(File audioFile) async {
    try {
      var uri = Uri.parse("$_baseUrl/songs/match");
      var userId = await getCookie("id"); // ou récupère-le autrement si nécessaire

      var request = http.MultipartRequest("POST", uri)
        ..fields['user_id'] = userId! // Ajout du user_id au corps de la requête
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
