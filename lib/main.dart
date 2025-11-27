import 'package:flutter/material.dart';
import 'package:minimal_music_player/pages/home_page.dart';
import 'package:minimal_music_player/providers/music_player_provider.dart';
import 'package:minimal_music_player/providers/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => MusicPlayerProvider()),
      ],
      child: const MinimalMusicPlayer(),
    ),
  );
}

class MinimalMusicPlayer extends StatelessWidget {
  const MinimalMusicPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          theme: themeProvider.currentTheme,
          debugShowCheckedModeBanner: false,
          home: const MusicPlaylistPage(),
        );
      },
    );
  }
}
