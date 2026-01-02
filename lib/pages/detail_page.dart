import 'package:flutter/material.dart';
import '../models/character.dart';

class DetailPage extends StatelessWidget {
  final Character character;
  const DetailPage({required this.character, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(character.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(character.imageUrl, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Text(
              character.name,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(label: Text(character.status)),
                const SizedBox(width: 8),
                Chip(label: Text(character.species)),
                const SizedBox(width: 8),
                Chip(label: Text(character.gender)),
              ],
            ),
            const SizedBox(height: 12),
            Text('Origin: ${character.origin}'),
          ],
        ),
      ),
    );
  }
}
