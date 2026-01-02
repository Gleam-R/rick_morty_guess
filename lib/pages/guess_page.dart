import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/guess_provider.dart';
import '../models/character.dart';

class GuessPage extends StatelessWidget {
  const GuessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final guess = Provider.of<GuessProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Guess The Character")),
      body: Center(
        child: guess.loading
            ? const CircularProgressIndicator()
            : guess.target == null
            ? ElevatedButton(
                onPressed: () => guess.generateRound(),
                child: const Text("Start Game"),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Character image only (no name!)
                  Image.network(
                    guess.target!.imageUrl,
                    width: 220,
                    height: 220,
                    errorBuilder: (_, __, ___) => const Icon(Icons.error),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Which character is this?",
                    style: TextStyle(fontSize: 20),
                  ),

                  const SizedBox(height: 16),

                  ...guess.options.map(
                    (Character c) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: ElevatedButton(
                        onPressed: () {
                          final correct = guess.checkAnswer(c);
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(correct ? "Correct!" : "Wrong!"),
                              content: Text(
                                correct
                                    ? "Nice job!"
                                    : "Correct answer: ${guess.target!.name}",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    guess.generateRound();
                                  },
                                  child: const Text("Next"),
                                ),
                              ],
                            ),
                          );
                        },
                        child: Text(c.name),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
