import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rick_morty_guess/providers/guess_provider.dart';
import 'providers/character_provider.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const RickApp());
}

class RickApp extends StatelessWidget {
  const RickApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CharacterProvider()),
        ChangeNotifierProvider(create: (_) => GuessProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Rick and Morty Guess - demo',
        theme: ThemeData(primarySwatch: Colors.blueGrey),
        home: const HomePage(),
      ),
    );
  }
}
