import 'dart:io';
import 'package:Iftlz/model/global_account.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';



class MatchSongService {
  final String _baseUrl = "https://iftlzaudio.hodindorian.com"; // Remplace par ton URL

  Future<String> sendAudioFile(File audioFile, AccountGlobal user) async {
    try {
      var uri = Uri.parse("http://10.0.2.2:8000/songs/match");

      // Création de la requête multipart
      var request = http.MultipartRequest("POST", uri)
        ..headers.addAll({
          'accept': 'application/json',
          'Content-Type': 'multipart/form-data', // souvent facultatif ici, géré automatiquement
        })
        ..fields['user_id'] = user.id.toString() // s'assurer que c'est une string
        ..files.add(await http.MultipartFile.fromPath(
          'file',
          audioFile.path,
          contentType: MediaType('audio', 'mp3'),
        ));

      // Envoi de la requête
      var response = await request.send();

      // Traitement de la réponse
      if (response.statusCode == 200) {
        return await response.stream.bytesToString();
      }else{
        throw Exception("Erreur serveur: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur d'envoi du fichier: $e");
    }
  }

}
