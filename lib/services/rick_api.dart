import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/character.dart';

class RickApiService {
  static const String _baseUrl = 'https://rickandmortyapi.com/api';

  static Future<Character> fetchCharacterById(int id) async {
    final url = Uri.parse('$_baseUrl/character/$id');
    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception('Failed to load character (status ${res.statusCode})');
    }

    final data = json.decode(res.body) as Map<String, dynamic>;
    return Character.fromJson(data);
  }

  // Fetch multiple characters by list of IDs
  static Future<List<Character>> fetchMultiple(List<int> ids) async {
    final url = Uri.parse('$_baseUrl/character/${ids.join(',')}');

    final res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception('Failed to fetch multiple characters');
    }

    final data = jsonDecode(res.body);

    if (data is List) {
      return data.map((e) => Character.fromJson(e)).toList();
    } else {
      // If API returns a single object
      return [Character.fromJson(data)];
    }
  }
}
