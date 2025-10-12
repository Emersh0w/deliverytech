import 'dart:io';
import 'package:flutter/material.dart';
import 'package:myapp/src/shared/models/player_model.dart';

class PlayerCard extends StatelessWidget {
  const PlayerCard({
    super.key,
    required this.player,
    this.onTap,
  });

  final Player player;
  final VoidCallback? onTap;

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
                backgroundImage: player.photoPath != null && player.photoPath!.isNotEmpty
                    ? FileImage(File(player.photoPath!))
                    : null,
                child: player.photoPath == null || player.photoPath!.isEmpty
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
                    Row(
                      children: [
                        // Position Chip
                        if (player.position != null)
                          Chip(
                            label: Text(player.position!),
                            backgroundColor: const Color(0xFF4A80F0),
                            labelStyle: const TextStyle(
                              color: Colors.white, 
                              fontWeight: FontWeight.w500
                              ),
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            visualDensity: VisualDensity.compact,
                          ),
                        const SizedBox(width: 8),
                        // Shirt Number Chip
                        if (player.jerseyNumber != null)
                          Chip(
                            label: Text('#${player.jerseyNumber}'),
                            backgroundColor: Colors.grey.shade300,
                            labelStyle: const TextStyle(color: Colors.black87),
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            visualDensity: VisualDensity.compact,
                          ),
                        const SizedBox(width: 8),
                        // Subscription Type Chip
                        if (player.ticket != null)
                          Chip(
                            label: Text(player.ticket!),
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
