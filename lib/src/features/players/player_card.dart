import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:myapp/src/features/players/player_provider.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:myapp/src/shared/services/database_service.dart';
import 'package:myapp/src/shared/services/form_helpers.dart';

class PlayerCard extends StatefulWidget {
  const PlayerCard({
    super.key,
    required this.player,
    this.onTap,
    this.isSelecting = false,
    this.isSelected = false,
  });

  final Player player;
  final VoidCallback? onTap;
  final bool isSelecting;
  final bool isSelected;

  @override
  State<PlayerCard> createState() => _PlayerCardState();
}

class _PlayerCardState extends State<PlayerCard> {
  late MoneyMaskedTextController _priceController;

  @override
  void initState() {
    super.initState();
    _priceController = MoneyMaskedTextController(
      leftSymbol: 'R\$ ',
      decimalSeparator: ',',
      thousandSeparator: '.',
    );
    _priceController.updateValue(widget.player.price);
  }

  @override
  void didUpdateWidget(covariant PlayerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.player.price != oldWidget.player.price) {
      _priceController.updateValue(widget.player.price);
    }
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double cardWidth = 280.0;
    final double imageSize = screenWidth * 0.24;

    return Container(
      width: cardWidth,
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4.0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12.0),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Coluna Esquerda (Imagem)
              CircleAvatar(
                radius: imageSize / 2,
                backgroundImage: widget.player.photoUrl != null
                    ? CachedNetworkImageProvider(widget.player.photoUrl!)
                    : null,
                child: widget.player.photoUrl == null
                    ? Icon(Icons.person, size: imageSize * 0.6)
                    : null,
              ),
              const SizedBox(width: 12.0),
              // Coluna Direita (Conteúdo)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // Alinhamento à esquerda
                  mainAxisAlignment: MainAxisAlignment.start, // Alinhamento ao início
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart, // Alinhamento estrito à esquerda
                      child: Text(
                        widget.player.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Divider(height: 8.0, thickness: 1.0),
                    StreamBuilder<List<Map<String, dynamic>>>(
                      stream: DatabaseService.instance.getPlayerPositionsStream(widget.player.id!),
                      builder: (context, snapshot) {
                        List<int> selectedPositions = [];
                        if (snapshot.hasData) {
                          selectedPositions = snapshot.data!
                              .map((row) => row['position_id'] as int)
                              .toList();
                        }

                        return Align(
                           alignment: AlignmentDirectional.centerStart, // Alinhamento estrito à esquerda
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start, // Alinhamento ao início
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: PlayerPosition.values.map((position) {
                              final isSelected = selectedPositions.contains(position.id);
                              return Padding(
                                padding: const EdgeInsets.only(right: 4.0), // chipSpacing
                                child: ChoiceChip(
                                  label: Text(position.shortName),
                                  selected: isSelected,
                                  onSelected: null, // Chips are for display only in card
                                  labelStyle: TextStyle(
                                    fontSize: 12,
                                    color: isSelected ? Colors.white : Colors.black87,
                                  ),
                                  selectedColor: Theme.of(context).primaryColor,
                                  backgroundColor: Colors.grey[200],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  padding: EdgeInsets.zero,
                                  visualDensity: VisualDensity.compact,
                                ),
                              );
                            }).toList(),
                          ),
                        );
                      },
                    ),
                    // Exibir preço apenas se não estiver selecionando
                    if (!widget.isSelecting) ...[
                       const SizedBox(height: 8.0),
                       Align(
                          alignment: AlignmentDirectional.centerStart, // Alinhamento estrito à esquerda
                         child: Text(
                           _priceController.text,
                           style: Theme.of(context).textTheme.titleMedium?.copyWith(
                             color: Theme.of(context).colorScheme.secondary,
                             fontWeight: FontWeight.bold,
                           ),
                         ),
                       ),
                    ],
                  ],
                ),
              ),
              // Checkbox de seleção
              if (widget.isSelecting)
                Container(
                  width: 24.0,
                  height: 24.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.isSelected
                        ? Theme.of(context).primaryColor
                        : Colors.grey[300],
                  ),
                  child: widget.isSelected
                      ? const Icon(Icons.check, size: 16.0, color: Colors.white)
                      : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}