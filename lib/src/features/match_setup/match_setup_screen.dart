import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:myapp/src/features/players/player_provider.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'team_assembly_screen.dart';

class MatchSetupScreen extends StatefulWidget {
  const MatchSetupScreen({super.key});

  @override
  MatchSetupScreenState createState() => MatchSetupScreenState();
}

class MatchSetupScreenState extends State<MatchSetupScreen> {
  final List<Player> _selectedPlayers = [];

  void _onPlayerSelected(bool? selected, Player player) {
    setState(() {
      if (selected == true) {
        _selectedPlayers.add(player);
      } else {
        _selectedPlayers.remove(player);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Partida: Selecionar Jogadores'),
        centerTitle: true,
      ),
      body: Consumer<PlayerProvider>(
        builder: (context, playerProvider, child) {
          if (playerProvider.players.isEmpty) {
            return const Center(
              child: Text(
                'Cadastre jogadores primeiro!',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }
          return ListView.builder(
            itemCount: playerProvider.players.length,
            itemBuilder: (context, index) {
              final player = playerProvider.players[index];
              final isSelected = _selectedPlayers.contains(player);
              return CheckboxListTile(
                title: Text(player.name),
                subtitle: Text(player.position ?? 'Sem posição definida'),
                value: isSelected,
                onChanged: (bool? selected) {
                  _onPlayerSelected(selected, player);
                },
                secondary: CircleAvatar(
                  child: Text(player.name.isNotEmpty ? player.name[0] : 'J'),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: _selectedPlayers.length > 1
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => TeamAssemblyScreen(selectedPlayers: _selectedPlayers),
                  ),
                );
              },
              label: const Text('Montar Times'),
              icon: const Icon(Icons.arrow_forward),
            )
          : null,
    );
  }
}
