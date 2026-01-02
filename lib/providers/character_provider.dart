import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/rick_api.dart';

class CharacterProvider with ChangeNotifier {
  Character? __character;
  bool _loading = false;
  String? _errorMessage;

  Character? get character => __character;
  bool get loading => _loading;
  String? get errorMessage => _errorMessage;

  Future<void> loadCharacter(int id) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final c = await RickApiService.fetchCharacterById(id);
      __character = c;
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void clear() {
    __character = null;
    _errorMessage = null;
    notifyListeners();
  }
}
