import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/players/player_provider.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'add_edit_player_screen.dart';
import 'player_card.dart';

class PlayersScreen extends StatelessWidget {
  const PlayersScreen({super.key});

  void _navigateAndHandlePlayer(BuildContext context, {Player? player}) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddEditPlayerScreen(player: player),
      ),
    );

    if (result != null && result is Player) {
      if (!context.mounted) return;
      final provider = Provider.of<PlayerProvider>(context, listen: false);
      if (player != null) {
        provider.updatePlayer(result);
      } else {
        provider.addPlayer(result);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gerenciar Jogadores'),
        centerTitle: true,
      ),
      body: Consumer<PlayerProvider>(
        builder: (context, provider, child) {
          if (provider.players.isEmpty) {
            return const Center(
              child: Text(
                'Nenhum jogador cadastrado.\nToque em "+" para adicionar o primeiro!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: provider.players.length,
            itemBuilder: (context, index) {
              Player player = provider.players[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4.0),
                child: PlayerCard(
                  player: player,
                  onTap: () => _navigateAndHandlePlayer(context, player: player),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateAndHandlePlayer(context),
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
