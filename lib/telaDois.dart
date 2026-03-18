import 'package:flutter/material.dart';

class TelaDois extends StatelessWidget {
  final String escolhaApp;
  final String escolhaJogador;
  final String resultado;

  const TelaDois({
    super.key,
    required this.escolhaApp,
    required this.escolhaJogador,
    required this.resultado,
  });

  String get _imagemResultado {
    if (resultado == 'venceu') {
      return 'assets/images/icons8-vitoria-48.png';
    }
    if (resultado == 'perdeu') {
      return 'assets/images/icons8-perder-48.png';
    }
    return 'assets/images/icons8-aperto-de-maos-100.png';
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
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ChoiceCircle(imagePath: escolhaApp, size: 120),
                const SizedBox(height: 14),
                const Text(
                  'Escolha do APP',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 70),
                _ChoiceCircle(imagePath: escolhaJogador, size: 120),
                const SizedBox(height: 14),
                const Text(
                  'Sua Escolha',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 50),
                Image.asset(_imagemResultado, width: 170, fit: BoxFit.contain),
                const SizedBox(height: 12),
                Text(
                  'Voce $resultado',
                  style: const TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF1D1D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    'Jogar novamente',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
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
