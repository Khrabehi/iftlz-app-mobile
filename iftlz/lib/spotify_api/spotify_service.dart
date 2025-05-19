import 'dart:convert';
import 'package:http/http.dart' as http;
import 'spotify_config.dart';

class SpotifyService {
  String? _accessToken;

  Future<void> _authenticate() async {
    final response = await http.post(
      Uri.parse('https://accounts.spotify.com/api/token'),
      headers: {
        'Authorization': 'Basic ${base64Encode(utf8.encode(
            '${SpotifyConfig.clientId}:${SpotifyConfig.clientSecret}'))}',
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {'grant_type': 'client_credentials'},
    );

    if (response.statusCode == 200) {
      _accessToken = jsonDecode(response.body)['access_token'];
    } else {
      throw Exception("Échec de l'authentification Spotify");
    }
  }

  Future<Map<String, dynamic>> getArtistInfo(String artistName) async {
    if (_accessToken == null) {
      await _authenticate();
    }

    final response = await http.get(
      Uri.parse('${SpotifyConfig.baseUrl}/search?q=$artistName&type=artist'),
      headers: {'Authorization': 'Bearer $_accessToken'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['artists']['items'].isNotEmpty
          ? data['artists']['items'][0]
          : {};
    } else {
      throw Exception("Erreur lors de la récupération des données");
    }
  }

  Future<Map<String, dynamic>?> getTrackInfo(String trackName, String artistName) async {
    if (_accessToken == null) {
      await _authenticate();
    }

    final response = await http.get(
      Uri.parse('${SpotifyConfig.baseUrl}/search?q=track:$trackName%20artist:$artistName&type=track&limit=1'),
      headers: {'Authorization': 'Bearer $_accessToken'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["tracks"]["items"].isNotEmpty) {
        return data["tracks"]["items"][0];
      }
    }
    return null;
  }

  Future<Map<String, dynamic>?> getAlbumInfo(String albumName, String artistName) async {
    if (_accessToken == null) {
      await _authenticate();
    }

    final response = await http.get(
      Uri.parse('${SpotifyConfig.baseUrl}/search?q=album:$albumName%20artist:$artistName&type=album&limit=1'),
      headers: {'Authorization': 'Bearer $_accessToken'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["albums"]["items"].isNotEmpty) {
        return data["albums"]["items"][0];
      }
    }
    return null;
  }

  Future<String?> getAlbumCoverForSpecifiedTrack(String trackName, String artistName) async {
    if (_accessToken == null) {
      await _authenticate();
    }
    final http.Response response;

    if(trackName == ""){
      return null;
    }else if(artistName == ""){
      response = await http.get(
        Uri.parse('${SpotifyConfig.baseUrl}/search?q=track:$trackName&type=track&limit=1'),
        headers: {'Authorization': 'Bearer $_accessToken'},
      );
    }else{
      response = await http.get(
        Uri.parse('${SpotifyConfig.baseUrl}/search?q=track:$trackName%20artist:$artistName&type=track&limit=1'),
        headers: {'Authorization': 'Bearer $_accessToken'},
      );
    }

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["tracks"]["items"].isNotEmpty) {
        return data["tracks"]["items"][0]["album"]["images"][0]["url"];
      }
    }
    return null;
  }
}
