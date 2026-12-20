class SongModel {
  final int id;
  final String title;
  final String artist;
  final String album;
  final String path;
  final Duration duration;
  final String? artwork;

  SongModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.path,
    required this.duration,
    this.artwork,
  });
}
