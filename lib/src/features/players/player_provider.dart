import 'package:flutter/material.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:myapp/src/shared/services/database_service.dart';

class PlayerProvider with ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();

  List<Player> _players = [];
  List<Player> get players => _players;

  PlayerProvider() {
    loadPlayers();
  }

  Future<void> loadPlayers() async {
    _players = await _databaseService.getPlayers();
    notifyListeners();
  }

  Future<void> addPlayer(Player player) async {
    await _databaseService.insertPlayer(player);
    await loadPlayers(); // Reload the list from DB
  }

  Future<void> updatePlayer(Player player) async {
    await _databaseService.updatePlayer(player);
    await loadPlayers();
  }

  Future<void> deletePlayer(int id) async {
    await _databaseService.deletePlayer(id);
    await loadPlayers();
  }
}
