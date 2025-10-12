import 'dart:math';
import 'package:flutter/material.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:myapp/src/features/gameplay/game_screen.dart';

class TeamAssemblyScreen extends StatefulWidget {
  final List<Player> selectedPlayers;

  const TeamAssemblyScreen({super.key, required this.selectedPlayers});

  @override
  TeamAssemblyScreenState createState() => TeamAssemblyScreenState();
}

class TeamAssemblyScreenState extends State<TeamAssemblyScreen> {
  List<Player> teamA = [];
  List<Player> teamB = [];

  void _autoAssignTeams() {
    setState(() {
      widget.selectedPlayers.shuffle(Random());
      int half = (widget.selectedPlayers.length / 2).ceil();
      teamA = widget.selectedPlayers.sublist(0, half);
      teamB = widget.selectedPlayers.sublist(half);
    });
  }

  Widget _buildTeamList(String title, List<Player> team) {
    return Expanded(
      child: Column(
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Expanded(
            child: DragTarget<Player>(
              onWillAcceptWithDetails: (details) => !team.contains(details.data),
              onAcceptWithDetails: (details) {
                setState(() {
                  final player = details.data;
                  teamA.remove(player);
                  teamB.remove(player);
                  team.add(player);
                });
              },
              builder: (context, candidateData, rejectedData) {
                return Card(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: ListView.builder(
                    itemCount: team.length,
                    itemBuilder: (context, index) {
                      final player = team[index];
                      return Draggable<Player>(
                        data: player,
                        feedback: CircleAvatar(
                          child: Text(
                            player.name.isNotEmpty ? player.name[0] : 'J',
                          ),
                        ),
                        childWhenDragging: Opacity(
                          opacity: 0.5,
                          child: ListTile(
                            title: Text(player.name),
                            leading: CircleAvatar(
                              child: Text(
                                player.name.isNotEmpty ? player.name[0] : 'J',
                              ),
                            ),
                          ),
                        ),
                        child: ListTile(
                          title: Text(player.name),
                          leading: CircleAvatar(
                            child: Text(
                              player.name.isNotEmpty ? player.name[0] : 'J',
                            ),
                          ),
                        ),
                      );
                    },
                  ),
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
    // Initially, you might want to auto-assign teams if they are empty.
    if (teamA.isEmpty && teamB.isEmpty && widget.selectedPlayers.isNotEmpty) {
      // Post-frame callback to avoid calling setState during build.
      WidgetsBinding.instance.addPostFrameCallback((_) => _autoAssignTeams());
    }
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Montagem dos Times'),
        actions: [
          if (teamA.isNotEmpty && teamB.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.play_arrow),
              tooltip: 'Iniciar Jogo',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        GameScreen(teamA: teamA, teamB: teamB),
                  ),
                );
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _autoAssignTeams,
              icon: const Icon(Icons.shuffle),
              label: const Text('Sortear Times'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Row(
                children: [
                  _buildTeamList('Time A', teamA),
                  const SizedBox(width: 8),
                  _buildTeamList('Time B', teamB),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
