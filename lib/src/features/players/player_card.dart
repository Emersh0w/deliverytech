import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:myapp/src/shared/services/database_service.dart';

class PlayerCard extends StatelessWidget {
  const PlayerCard({
    super.key,
    required this.player,
    this.onTap,
  });

  final Player player;
  final VoidCallback? onTap;

  // Helper to get the first position from the enum by its ID
  PlayerPosition? _getPositionById(int id) {
    try {
      return PlayerPosition.values.firstWhere((pos) => pos.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16.0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Player Image
              CircleAvatar(
                radius: 35,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: player.photoUrl != null && player.photoUrl!.isNotEmpty
                    ? CachedNetworkImageProvider(player.photoUrl!)
                    : null,
                child: player.photoUrl == null || player.photoUrl!.isEmpty
                    ? const Icon(Icons.person, size: 35, color: Colors.grey)
                    : null,
              ),
              const SizedBox(width: 16),
              // Player Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Player Name
                    Text(
                      player.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Divider(height: 12, thickness: 1),
                    // Chips Row
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        // Position Chip
                        StreamBuilder<List<Map<String, dynamic>>>(
                          stream: DatabaseService.instance.getPlayerPositionsStream(player.id!),
                          builder: (context, snapshot) {
                            if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                              final firstPositionId = snapshot.data!.first['position_id'] as int;
                              final position = _getPositionById(firstPositionId);
                              if (position != null) {
                                return Chip(
                                  label: Text(position.name),
                                  backgroundColor: const Color(0xFF4A80F0),
                                  labelStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  visualDensity: VisualDensity.compact,
                                );
                              }
                            }
                            return const SizedBox.shrink(); // Return empty if no position
                          },
                        ),
                        // Shirt Number Chip
                        if (player.shirtNumber != null)
                          Chip(
                            label: Text('#${player.shirtNumber}'),
                            backgroundColor: Colors.grey.shade300,
                            labelStyle: const TextStyle(color: Colors.black87),
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            visualDensity: VisualDensity.compact,
                          ),
                        // Subscription Type Chip
                        Chip(
                          label: Text(player.subscriptionType.displayName),
                          backgroundColor: Colors.grey.shade300,
                          labelStyle: const TextStyle(color: Colors.black87),
                           padding: const EdgeInsets.symmetric(horizontal: 8.0),
                           visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}