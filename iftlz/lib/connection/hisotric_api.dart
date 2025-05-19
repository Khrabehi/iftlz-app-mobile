import 'dart:convert';
import 'package:Iftlz/model/histoery_item.dart';
import 'package:http/http.dart' as http;

class HistoryService {
  final String _baseUrl = "https://iftlzaudio.hodindorian.com"; // Remplace par ton URL

  Future<List<HistoryItem>> fetchUserHistory(String userId, {int limit = 10}) async {
    try {
      final uri = Uri.parse("$_baseUrl/users/$userId/history?limit=$limit");

      final response = await http.get(uri, headers: {
        'accept': 'application/json',
      });

      if (response.statusCode == 200) {
        final body = json.decode(response.body);

        if (body is Map && body.containsKey('message')) {
          return [];
        }

        return (body as List)
            .map((item) => HistoryItem.fromJson(item))
            .toList();
      } else {
        throw Exception("Erreur serveur: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur de récupération de l'historique: $e");
    }
  }
}
