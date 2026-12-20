#!/bin/bash
set -e

echo "==> إنشاء هيكل مشروع NovaBeat..."

mkdir -p lib/theme lib/models lib/services lib/widgets lib/screens

# 1. pubspec.yaml
cat > pubspec.yaml << 'EOF'
name: novabeat
description: NovaBeat - مشغل موسيقى احترافي
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  just_audio: ^0.9.36
  on_audio_query: ^2.9.0
  audio_service: ^0.18.12
  palette_generator: ^0.3.3+3
  permission_handler: ^11.0.1
  cupertino_icons: ^1.0.6

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true
EOF

# 2. lib/main.dart
cat > lib/main.dart << 'EOF'
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Permission.storage.request();
  runApp(const NovaBeatApp());
}

class NovaBeatApp extends StatelessWidget {
  const NovaBeatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NovaBeat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
EOF

# 3. lib/theme/app_theme.dart
cat > lib/theme/app_theme.dart << 'EOF'
import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF0B0B12);
  static const Color cardDark = Color(0xFF161622);
  static const Color accent = Color(0xFF7C4DFF);
  static const Color accentSecondary = Color(0xFF00E5FF);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bgDark,
        primaryColor: accent,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          bodyLarge: TextStyle(color: Colors.white),
        ),
      );

  static LinearGradient get mainGradient => const LinearGradient(
        colors: [Color(0xFF7C4DFF), Color(0xFF00E5FF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}
EOF

# 4. lib/models/song_model.dart
cat > lib/models/song_model.dart << 'EOF'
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
EOF

# 5. lib/services/audio_service.dart
cat > lib/services/audio_service.dart << 'EOF'
import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioPlayer player = AudioPlayer();

  static Future<void> playSong(String path) async {
    await player.setAudioSource(AudioSource.uri(Uri.file(path)));
    player.play();
  }

  static Future<void> playPause() async {
    if (player.playing) {
      await player.pause();
    } else {
      await player.play();
    }
  }

  static Future<void> stop() async {
    await player.stop();
  }

  static Future<void> seek(Duration position) async {
    await player.seek(position);
  }
}
EOF

echo "==> تم إنشاء الملفات الأساسية بنجاح"
