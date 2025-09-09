import 'package:flutter/material.dart';
import 'song.dart';

class LikeSongScreen extends StatefulWidget {
  final List<Song> playlistSongs;
  final Function(Song) toggleLike;

  const LikeSongScreen({
    super.key,
    required this.playlistSongs,
    required this.toggleLike,
  });

  @override
  State<LikeSongScreen> createState() => _LikeSongScreenState();
}

class _LikeSongScreenState extends State<LikeSongScreen> {
  late List<Song> likedSongs;

  @override
  void initState() {
    super.initState();
    likedSongs = widget.playlistSongs.where((s) => s.isLiked).toList();
  }

  void removeSong(Song song) {
    widget.toggleLike(song);
    setState(() {
      likedSongs.removeWhere((s) => s.id == song.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (likedSongs.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        appBar: AppBar(
          title: const Text(
            'Liked Songs',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFF121212),
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        body: const Center(
          child: Text('No liked songs',
              style: TextStyle(color: Colors.grey, fontSize: 16)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          'Liked Songs',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF121212),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: likedSongs.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: likedSongCard(likedSongs[index]),
          );
        },
      ),
    );
  }

  Widget likedSongCard(Song song) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.purple.shade400, Colors.blue.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [BoxShadow(color: Colors.black, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.music_note, color: Colors.white, size: 48),
          const SizedBox(height: 8),
          Text(song.title,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(song.artist,
              style: const TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () => removeSong(song),
            ),
          ),
        ],
      ),
    );
  }
}
