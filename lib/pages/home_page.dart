import 'package:flutter/material.dart';
import 'package:minimal_music_player/pages/music_player_page.dart';
import 'package:minimal_music_player/pages/settings_page.dart';
import 'package:minimal_music_player/store/songs.dart';
import 'package:provider/provider.dart';
import 'package:minimal_music_player/providers/music_player_provider.dart';

class MusicPlaylistPage extends StatelessWidget {
  const MusicPlaylistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "S H A B A N A",
          style: TextStyle(letterSpacing: 2.0),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: Center(child: Icon(Icons.music_note, size: 56)),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 25.0),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 25.0,
                          vertical: 8.0,
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        leading: Icon(Icons.home),
                        title: Text("H O M E"),
                      ),

                      ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 25.0,
                          vertical: 8.0,
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => SettingsPage(),
                            ),
                          );
                        },
                        leading: Icon(Icons.settings),
                        title: Text("S E T T I N G S"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: ListView.builder(
          itemCount: songs.length,
          itemBuilder: (context, index) {
            Song song = songs[index];
            return ListTile(
              onTap: () {
                final provider = Provider.of<MusicPlayerProvider>(
                  context,
                  listen: false,
                );
                provider.setTrack(index, playNow: false);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      provider.setTrack(index, playNow: true);
                      return MusicPlayerPage();
                    },
                  ),
                );
              },
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  color: const Color.fromARGB(11, 255, 255, 255),
                ),
              ),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(song.songCoverImage),
              ),
              title: Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: Text(
                  song.songName,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(left: 25.0),
                child: Text(
                  song.songArtistName,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 150, 150, 150),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
