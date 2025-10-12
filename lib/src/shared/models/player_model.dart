class Player {
  final int? id;
  final String name;
  final int? jerseyNumber;
  final String? position;
  final String? photoPath;
  final int? skillLevel;
  final bool isHousePlayer;

  Player({
    this.id,
    required this.name,
    this.jerseyNumber,
    this.position,
    this.photoPath,
    this.skillLevel,
    this.isHousePlayer = false,
  });

  // Convert a Player object into a Map object.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'jerseyNumber': jerseyNumber,
      'position': position,
      'photoPath': photoPath,
      'skillLevel': skillLevel,
      'isHousePlayer': isHousePlayer ? 1 : 0,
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
      skillLevel: map['skillLevel'],
      isHousePlayer: map['isHousePlayer'] == 1,
    );
  }
}
