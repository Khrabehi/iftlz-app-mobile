import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class AddSongService {
  final String _baseUrl = "https://iftlzaudio.hodindorian.com";

  Future<String> addSong(File audioFile, String title, String artist) async {
    try {
      var uri = Uri.parse("$_baseUrl/songs");

      var request = http.MultipartRequest("POST", uri)
        ..headers.addAll({
          'accept': 'application/json',
          // Content-Type est automatiquement géré pour multipart
        })
        ..fields['title'] = title
        ..fields['artist'] = artist
        ..files.add(await http.MultipartFile.fromPath(
          'file',
          audioFile.path,
          contentType: _getContentType(audioFile.path),
        ));

      var response = await request.send();

      if (response.statusCode == 200) {
        return await response.stream.bytesToString();
      } else {
        throw Exception("Erreur serveur: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur lors de l'ajout de la chanson: $e");
    }
  }

  MediaType _getContentType(String filePath) {
    final extension = filePath.split('.').last.toLowerCase();
    switch (extension) {
      case 'mp3':
        return MediaType('audio', 'mpeg');
      case 'wav':
        return MediaType('audio', 'wav');
      case 'ogg':
        return MediaType('audio', 'ogg');
      case 'flac':
        return MediaType('audio', 'flac');
      case 'm4a':
        return MediaType('audio', 'mp4'); // ou m4a/mp4
      default:
        return MediaType('application', 'octet-stream');
    }
  }
}
