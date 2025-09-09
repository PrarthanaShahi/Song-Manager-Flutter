class Song {
  final String id;
  final String title;
  final String artist;
  final bool isLiked;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    this.isLiked = false,
  });

  Song copyWith({
    String? id,
    String? title,
    String? artist,
    bool? isLiked,
  }) {
    return Song(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
