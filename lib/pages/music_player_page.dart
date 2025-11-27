import 'package:flutter/material.dart';
import 'package:minimal_music_player/providers/music_player_provider.dart';
import 'package:minimal_music_player/store/songs.dart';
import 'package:provider/provider.dart';

class MusicPlayerPage extends StatefulWidget {
  const MusicPlayerPage({super.key});

  @override
  State<MusicPlayerPage> createState() => _MusicPlayerPageState();
}

class _MusicPlayerPageState extends State<MusicPlayerPage> {
  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.toString();
    final seconds = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final player = Provider.of<MusicPlayerProvider>(context, listen: false);
    Song song = songs[player.currentTrackIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(song.songName, style: TextStyle(fontSize: 20)),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: Image.asset(
                  song.songCoverImage == ''
                      ? 'assets/music_covers/fallback.png'
                      : song.songCoverImage,
                  width: 300,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),
              Text(
                song.songName,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(song.songArtistName, style: TextStyle(fontSize: 18)),
              SizedBox(height: 20),

              Consumer<MusicPlayerProvider>(
                builder: (context, player, child) {
                  final total = player.totalDuration;
                  final current = player.currentDuration;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(_formatDuration(current)),
                        Icon(Icons.shuffle),
                        Icon(Icons.repeat),
                        Text(_formatDuration(total)),
                      ],
                    ),
                  );
                },
              ),

              SizedBox(height: 20),

              Consumer<MusicPlayerProvider>(
                builder: (context, player, child) {
                  final total = player.totalDuration;
                  final current = player.currentDuration;
                  final maxSeconds = total.inSeconds > 0
                      ? total.inSeconds.toDouble()
                      : 1.0;
                  return Slider(
                    min: 0,
                    max: maxSeconds,
                    value: current.inSeconds.toDouble().clamp(0, maxSeconds),
                    activeColor: const Color.fromARGB(255, 216, 222, 24),
                    onChanged: (value) {
                      player.seekToSeconds(value.toInt());
                    },
                  );
                },
              ),

              SizedBox(height: 20),
              Consumer<MusicPlayerProvider>(
                builder: (context, player, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(Icons.skip_previous, size: 48),
                        onPressed: () {
                          setState(() {
                            song = songs[player.currentTrackIndex];
                          });
                          player.playPrevious();
                        },
                      ),
                      SizedBox(width: 40),
                      IconButton(
                        icon: Icon(
                          player.isPlaying
                              ? Icons.pause_circle_filled
                              : Icons.play_circle_fill,
                          size: 64,
                        ),
                        onPressed: () => player.playOrPause(),
                      ),
                      SizedBox(width: 40),
                      IconButton(
                        icon: Icon(Icons.skip_next, size: 48),
                        onPressed: () {
                          player.playNext();
                          setState(() {
                            song = songs[player.currentTrackIndex];
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
