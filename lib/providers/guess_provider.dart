import 'dart:math';
import 'package:flutter/material.dart';
import '../models/character.dart';
import '../services/rick_api.dart';

class GuessProvider with ChangeNotifier {
  Character? target;
  List<Character> options = [];
  bool loading = false;

  final int maxId = 826; // total karakter Rick & Morty

  Future<void> generateRound() async {
    loading = true;
    notifyListeners();

    try {
      final rand = Random();

      // 1. pick random target
      final targetId = rand.nextInt(maxId) + 1;
      final t = await RickApiService.fetchCharacterById(targetId);

      // 2. pick 3 random other IDs
      final Set<int> ids = {targetId};

      while (ids.length < 4) {
        ids.add(rand.nextInt(maxId) + 1);
      }

      final list = await RickApiService.fetchMultiple(ids.toList());

      // 3. shuffle options
      list.shuffle();

      target = t;
      options = list;
    } catch (e) {
      print("ERR: $e");
    }

    loading = false;
    notifyListeners();
  }

  bool checkAnswer(Character chosen) {
    return chosen.id == target?.id;
  }
}
