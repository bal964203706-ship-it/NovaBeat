import 'package:flutter/material.dart';
import 'package:on_audio_query/on_audio_query.dart';
import 'package:permission_handler/permission_handler.dart';
import '../theme/app_theme.dart';
import '../widgets/song_tile.dart';
import '../models/song_model.dart';
import '../services/audio_service.dart';
import 'player_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OnAudioQuery _audioQuery = OnAudioQuery();
  List<SongModel> songs = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadSongs();
  }

  Future<void> _loadSongs() async {
    final status = await Permission.storage.request();
    if (!status.isGranted) {
      setState(() => loading = false);
      return;
    }
    final data = await _audioQuery.querySongs(
      sortType: SongSortType.TITLE,
      orderType: OrderType.ASC_OR_SMALLER,
      uriType: UriType.EXTERNAL,
    );

    setState(() {
      songs = data
          .where((s) => s.duration != null && s.duration! > 30000)
          .map((s) => SongModel(
                id: s.id,
                title: s.title,
                artist: s.artist ?? 'فنان غير معروف',
                album: s.album ?? 'ألبوم غير معروف',
                path: s.data,
                duration: Duration(milliseconds: s.duration ?? 0),
                artwork: s.artwork,
              ))
          .toList();
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NovaBeat'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() => loading = true);
              _loadSongs();
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0B0B12), Color(0xFF1A1A2E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: loading
            ? const Center(
                child: CircularProgressIndicator(color: AppTheme.accent))
            : songs.isEmpty
                ? const Center(
                    child: Text('لا توجد أغاني على الجهاز',
                        style: TextStyle(color: Colors.white54, fontSize: 16)),
                  )
                : ListView.builder(
                    itemCount: songs.length,
                    itemBuilder: (context, index) {
                      final song = songs[index];
                      return SongTile(
                        song: song,
                        onTap: () async {
                          await AudioService.playSong(song.path);
                          if (mounted) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PlayerScreen(song: song),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
      ),
    );
  }
}
