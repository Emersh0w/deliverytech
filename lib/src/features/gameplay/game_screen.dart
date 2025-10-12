import 'package:flutter/material.dart';
import 'package:myapp/src/shared/models/player_model.dart';

class GameScreen extends StatefulWidget {
  final List<Player> teamA;
  final List<Player> teamB;

  const GameScreen({super.key, required this.teamA, required this.teamB});

  @override
  GameScreenState createState() => GameScreenState();
}

class GameScreenState extends State<GameScreen> {
  int scoreA = 0;
  int scoreB = 0;

  Widget _buildTeamDisplay(String teamName, int score, List<Player> players, VoidCallback onScore) {
    return Expanded(
      child: Column(
        children: [
          Text(teamName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(score.toString(), style: const TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
          IconButton(
            icon: const Icon(Icons.add_circle, size: 40),
            onPressed: onScore,
          ),
          const Divider(thickness: 2),
          Expanded(
            child: ListView.builder(
              itemCount: players.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text(players[index].name.isNotEmpty ? players[index].name[0] : 'J')),
                  title: Text(players[index].name),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partida em Andamento'),
        actions: [
          TextButton(
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                        title: const Text('Finalizar Partida'),
                        content: Text('Deseja realmente encerrar o jogo? Placar final: Time A $scoreA - $scoreB Time B'),
                        actions: [
                          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancelar')),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).popUntil((route) => route.isFirst);
                            },
                            child: const Text('Finalizar'),
                          ),
                        ],
                      ));
            },
            child: const Text('FINALIZAR', style: TextStyle(color: Colors.white)),
          )
        ],
      ),
      body: Row(
        children: [
          _buildTeamDisplay('Time A', scoreA, widget.teamA, () => setState(() => scoreA++)),
          const VerticalDivider(thickness: 2),
           _buildTeamDisplay('Time B', scoreB, widget.teamB, () => setState(() => scoreB++)),
        ],
      ),
    );
  }
}
