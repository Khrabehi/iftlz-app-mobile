class HistoryItem {
  final int musicId;
  final String title;
  final String artist;
  final DateTime lastPlayed;

  HistoryItem({
    required this.musicId,
    required this.title,
    required this.artist,
    required this.lastPlayed,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      musicId: json['music_id'],
      title: json['title'],
      artist: json['artist'],
      lastPlayed: DateTime.parse(json['last_played']),
    );
  }
}
