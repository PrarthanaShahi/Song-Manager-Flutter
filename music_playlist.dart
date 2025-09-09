import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'song.dart';
import 'like_song.dart';
import 'song_detail.dart';
import 'add_song.dart';

class MusicPlaylist extends StatefulWidget {
  const MusicPlaylist({super.key});

  @override
  State<MusicPlaylist> createState() => _MusiclistState();
}

class _MusiclistState extends State<MusicPlaylist> {
  final List<Song> songs = [
    Song(id: const Uuid().v4(), title: 'APT', artist: 'Rosé and Bruno Mars'),
    Song(id: const Uuid().v4(), title: 'Blue', artist: 'Yung Kai'),
    Song(id: const Uuid().v4(), title: 'Jump', artist: 'Blackpink', isLiked: true),
    Song(id: const Uuid().v4(), title: 'World', artist: 'Seventeen'),
    Song(id: const Uuid().v4(), title: 'Permission to Dance', artist: 'BTS', isLiked: true),
    Song(id: const Uuid().v4(), title: 'Love', artist: 'Wave to Earth'),
    Song(id: const Uuid().v4(), title: 'Birds of a Feather', artist: 'Billie Eilish'),
    Song(id: const Uuid().v4(), title: 'Enchanted', artist: 'Taylor Swift'),
   
  ];

  void toggleLike(Song song) {
    setState(() {
      int index = songs.indexWhere((s) => s.id == song.id);
      if (index != -1) {
        songs[index] = song.copyWith(isLiked: !song.isLiked);
      }
    });
  }

  void deleteSong(Song song) {
    setState(() {
      songs.removeWhere((s) => s.id == song.id);
    });
  }

  void addSong(Song newSong) {
    setState(() {
      songs.add(newSong);
    });
  }

  void editSong(Song oldSong, Song updatedSong) {
    setState(() {
      int index = songs.indexWhere((s) => s.id == oldSong.id);
      if (index != -1) {
        songs[index] = updatedSong;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final likedSongsCount = songs.where((song) => song.isLiked).length;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      
      floatingActionButton: FloatingActionButton(
        
        backgroundColor: Colors.green[500],
        onPressed: () async {
          final newSong = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddSong()),
          );
          if (newSong != null) {
            addSong(newSong);
          }
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 50),
            Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: Colors.black, size: 30),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Hi, Prarthana 👋",
                        style: TextStyle(fontSize: 14, color: Colors.white),
                      ),
                      Text(
                        "Music Playlist",
                        style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.notifications_none, color: Colors.white, size: 30),
              ],
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LikeSongScreen(
                      playlistSongs: songs.where((song) => song.isLiked).toList(),
                      toggleLike: toggleLike,
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.favorite, color: Colors.red, size: 30),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Liked Songs",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "$likedSongsCount songs",
                            style: TextStyle(fontSize: 14, color: Colors.grey[400]),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "All Songs",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 8),
            
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.only(bottom: 80),
                itemBuilder: (context, index) {
                  print(index);
                  return songCard(songs[index]);
                },
                itemCount: songs.length,
                separatorBuilder: (context, index) => SizedBox(height: 16,),
                //reverse: true,
                // shrinkWrap: true,
                // children: songs.map((song) => Padding(
                //   padding: const EdgeInsets.symmetric(vertical: 8),
                //   child: songCard(song),
                // )).toList(),
              ),
            ),
            
          ],
        ),
      ),
    );
  }

  Widget songCard(Song song) {
    final List<List<Color>> gradients = [
      [Colors.purple.shade400, Colors.blue.shade400],
      [Colors.red.shade400, Colors.orange.shade400],
      [Colors.green.shade400, Colors.teal.shade400],
      [Colors.pink.shade400, Colors.purple.shade400],
      [Colors.yellow.shade600, Colors.orange.shade400],
    ];
    int colorIndex = songs.indexOf(song) % gradients.length;
    // print(song.title);
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SongDetailScreen(song: song)),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradients[colorIndex],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: [BoxShadow(color: Colors.white, blurRadius: 2)],
        ),
        child: Row(
          children: [
            const Icon(Icons.music_note, color: Colors.white, size: 48),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(song.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(song.artist, style: TextStyle(fontSize: 14, color: Colors.grey[200])),
                ],
              ),
            ),
            IconButton(
              icon: Icon(song.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: song.isLiked ? Colors.red : Colors.white),
              onPressed: () => toggleLike(song),
            ),
            IconButton(icon: const Icon(Icons.delete, color: Colors.white), onPressed: () => deleteSong(song)),
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.white),
              onPressed: () async {
                final updatedSong = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddSong(song: song)),
                );
                if (updatedSong != null) {
                  editSong(song, updatedSong);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
