import 'dart:math';

import 'package:aula_um/telaDois.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

enum Jogada { pedra, papel, tesoura }

String imagemDaJogada(Jogada jogada) {
  switch (jogada) {
    case Jogada.pedra:
      return 'assets/images/pedra.png';
    case Jogada.papel:
      return 'assets/images/papel.png';
    case Jogada.tesoura:
      return 'assets/images/tesoura.png';
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pedra, Papel, Tesoura',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      home: const MyHomePage(title: 'Primeira pagina'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Random _random = Random();
  Jogada? _escolhaAppPreview;

  String _resultadoDaRodada(Jogada jogador, Jogada app) {
    if (jogador == app) {
      return 'empatou';
    }

    final jogadorVenceu =
        (jogador == Jogada.pedra && app == Jogada.tesoura) ||
        (jogador == Jogada.papel && app == Jogada.pedra) ||
        (jogador == Jogada.tesoura && app == Jogada.papel);

    return jogadorVenceu ? 'venceu' : 'perdeu';
  }

  void _jogar(Jogada escolhaJogador) {
    final escolhaApp = Jogada.values[_random.nextInt(Jogada.values.length)];
    final resultado = _resultadoDaRodada(escolhaJogador, escolhaApp);

    setState(() {
      _escolhaAppPreview = escolhaApp;
    });

    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (context) => TelaDois(
              escolhaApp: imagemDaJogada(escolhaApp),
              escolhaJogador: imagemDaJogada(escolhaJogador),
              resultado: resultado,
            ),
          ),
        )
        .then((_) {
          setState(() {
            _escolhaAppPreview = null;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF3B3B),
        title: const Text(
          'Pedra,Papel, Tesoura',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: const Color(0xFFE9E9E9),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _ChoiceCircle(
              imagePath: _escolhaAppPreview == null
                  ? 'assets/images/padrao.png'
                  : imagemDaJogada(_escolhaAppPreview!),
              size: 120,
            ),
            const SizedBox(height: 14),
            Text(
              'Escolha do APP',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade900,
                decoration: TextDecoration.underline,
              ),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => _jogar(Jogada.pedra),
                  child: const _ChoiceCircle(
                    imagePath: 'assets/images/pedra.png',
                    size: 86,
                  ),
                ),
                GestureDetector(
                  onTap: () => _jogar(Jogada.papel),
                  child: const _ChoiceCircle(
                    imagePath: 'assets/images/papel.png',
                    size: 86,
                  ),
                ),
                GestureDetector(
                  onTap: () => _jogar(Jogada.tesoura),
                  child: const _ChoiceCircle(
                    imagePath: 'assets/images/tesoura.png',
                    size: 86,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _ChoiceCircle extends StatelessWidget {
  final String imagePath;
  final double size;

  const _ChoiceCircle({required this.imagePath, required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFF1F1F1),
              border: Border.all(color: const Color(0xFFB0B0B0), width: 2),
            ),
          ),
          Positioned(
            top: size * 0.04,
            left: size * 0.02,
            right: size * 0.02,
            child: Image.asset(
              imagePath,
              height: size * 0.62,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
