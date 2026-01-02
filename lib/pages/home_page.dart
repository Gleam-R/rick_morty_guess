import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_guess/pages/guess_page.dart';
import '../providers/character_provider.dart';
import 'detail_page.dart';
import '../widgets/character_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController(text: '1'); // default id 1

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CharacterProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Rick & Morty — Single Fetch')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Character ID',
                      hintText: '1..826',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    final id = int.tryParse(_controller.text);
                    if (id == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Masukkan ID valid')),
                      );
                      return;
                    }
                    provider.loadCharacter(id);
                  },
                  child: const Text('Fetch'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const GuessPage()),
                    );
                  },
                  child: const Text("Play Guess Game"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Status / loading / error
            if (provider.loading) const CircularProgressIndicator(),
            if (provider.errorMessage != null)
              Text('Error: ${provider.errorMessage}'),

            const SizedBox(height: 16),

            // Tampilkan character singkat
            if (provider.character != null)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DetailPage(character: provider.character!),
                    ),
                  );
                },
                child: CharacterCard(character: provider.character!),
              ),
          ],
        ),
      ),
    );
  }
}
