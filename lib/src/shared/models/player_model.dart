class Player {
  final int? id;
  final String? photoPath;
  final String name;
  final int? jerseyNumber;
  final String? position; // Goleiro, Volante, Meia, Atancante, Lateral, Zagueiro
  final String? ticket; // Mensalista, Convidado, Avulso 

  Player({
    this.id,
    required this.name,
    this.jerseyNumber,
    this.position,
    this.photoPath,
    this.ticket,
  });

  // Convert a Player object into a Map object.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'jerseyNumber': jerseyNumber,
      'position': position,
      'photoPath': photoPath,
      'ticket': ticket,
    };
  }

  // Extract a Player object from a Map object.
  factory Player.fromMap(Map<String, dynamic> map) {
    return Player(
      id: map['id'],
      name: map['name'],
      jerseyNumber: map['jerseyNumber'],
      position: map['position'],
      photoPath: map['photoPath'],
      ticket: map['ticket'],
    );
  }
}
