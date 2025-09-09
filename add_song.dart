import 'package:flutter/material.dart';
import 'song.dart';
import 'package:uuid/uuid.dart';

class AddSong extends StatefulWidget {
  final Song? song; 

  const AddSong({super.key, this.song});

  @override
  State<AddSong> createState() => _AddSongPageState();
}

class _AddSongPageState extends State<AddSong> {
  final _formKey = GlobalKey<FormState>();
  late String _title;
  late String _artist;

  @override
  void initState() {
    super.initState();
    
    _title = widget.song?.title ?? '';
    _artist = widget.song?.artist ?? '';
  }

  void _saveSong() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final updatedSong = widget.song == null
          ? Song(id: const Uuid().v4(), title: _title, artist: _artist) 
          : Song(id: widget.song!.id, title: _title, artist: _artist); 

      Navigator.pop(context, updatedSong);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.song != null;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Song' : 'Add New Song',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.greenAccent.shade200, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black, blurRadius: 10)],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  initialValue: _title,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Song Title',
                    labelStyle: TextStyle(color: Colors.grey[200]),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.3),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty) ? 'Please enter a song title' : null,
                  onSaved: (value) => _title = value!,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  initialValue: _artist,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: 'Artist Name',
                    labelStyle: TextStyle(color: Colors.grey[200]),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.3),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty) ? 'Please enter an artist name' : null,
                  onSaved: (value) => _artist = value!,
                ),
                const SizedBox(height: 32),
                InkWell(
                  onTap: _saveSong,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Colors.green, Colors.greenAccent]),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [BoxShadow(color: Colors.black, blurRadius: 2)],
                    ),
                    child: Center(
                      child: Text(
                        isEditing ? 'Update Song' : 'Add Song',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
