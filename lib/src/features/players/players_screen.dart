import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/players/player_provider.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'add_edit_player_screen.dart';

class PlayersScreen extends StatelessWidget {
  const PlayersScreen({super.key});

  void _navigateAndHandlePlayer(BuildContext context, {Player? player}) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AddEditPlayerScreen(player: player),
      ),
    );

    if (result != null && result is Player) {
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
            itemCount: provider.players.length,
            itemBuilder: (context, index) {
              Player player = provider.players[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(player.name.isNotEmpty ? player.name[0] : 'J'),
                  ),
                  title: Text(player.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('Camisa: ${player.jerseyNumber ?? 'N/A'} - Posição: ${player.position ?? 'N/A'}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext ctx) {
                          return AlertDialog(
                            title: const Text('Confirmar Exclusão'),
                            content: Text('Tem certeza que deseja excluir o jogador ${player.name}?'),
                            actions: <Widget>[
                              TextButton(
                                child: const Text('Cancelar'),
                                onPressed: () {
                                  Navigator.of(ctx).pop();
                                },
                              ),
                              TextButton(
                                child: const Text('Excluir', style: TextStyle(color: Colors.red)),
                                onPressed: () {
                                  provider.deletePlayer(player.id!);
                                  Navigator.of(ctx).pop();
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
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
