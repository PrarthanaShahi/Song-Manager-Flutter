import 'package:flutter/material.dart';
import 'song.dart';

class SongDetailScreen extends StatefulWidget {
  final Song song;

  const SongDetailScreen({super.key, required this.song});

  @override
  State<SongDetailScreen> createState() => _SongDetailScreenState();
}

class _SongDetailScreenState extends State<SongDetailScreen> {
  double _sliderValue = 0.4;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(icon: const Icon(Icons.chevron_left, color: Colors.white, size: 30), onPressed: () => Navigator.pop(context)),
                const Text('Now Playing', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(width: 48),
              ],
            ),
            const SizedBox(height: 50),
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Colors.purple.shade400, Colors.blue.shade400]),
                boxShadow: [BoxShadow(color: Colors.white, blurRadius: 20)],
              ),
              child: Icon(Icons.music_note, color: Colors.white, size: 100),
            ),
            const SizedBox(height: 32),
            Text(
              widget.song.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              widget.song.artist,
              style: TextStyle(fontSize: 18, color: Colors.grey[400]),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('00:42', style: TextStyle(color: Colors.grey[400])),
                Text('03:42', style: TextStyle(color: Colors.grey[400])),
              ],
            ),
            const SizedBox(height: 8),
            Slider(
              value: _sliderValue,
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
              activeColor: Colors.white,
              inactiveColor: Colors.grey[700],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.shuffle, color: Colors.grey[400], size: 30),
                Icon(Icons.skip_previous, color: Colors.white, size: 40),
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Colors.green.shade400, Colors.teal.shade400]),
                    boxShadow: [BoxShadow(color: Colors.white, blurRadius: 5)],
                  ),
                  child: const Icon(Icons.pause, color: Colors.white, size: 40),
                ),
                Icon(Icons.skip_next, color: Colors.white, size: 40),
                Icon(Icons.repeat, color: Colors.grey[400], size: 30),
              ],
            ),
            const Spacer(),
            Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(2.5))),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
