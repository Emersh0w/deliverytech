import 'package:flutter/material.dart';

class NewMatchScreen extends StatelessWidget {
  const NewMatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Partida'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text('Tela de Nova Partida'),
      ),
    );
  }
}
