class Song {
  int songIndex;
  String songName;
  String songArtistName;
  String songCoverImage;
  String songPath;

  Song({
    required this.songIndex,
    required this.songName,
    required this.songArtistName,
    required this.songCoverImage,
    required this.songPath,
  });
}

List<Song> songs = [
  Song(
    songIndex: 0,
    songName: 'Perfect - Ed Sheeran',
    songArtistName: 'Ed Sheeran',
    songCoverImage: 'assets/music_covers/perfect_cover.jpg',
    songPath: 'music_files/Ed Sheeran - Perfect.mp3',
  ),
  Song(
    songIndex: 1,
    songName: 'Without Me - Halsey ft . Juice WRLD',
    songArtistName: 'Halsey ft . Juice WRLD',
    songCoverImage: 'assets/music_covers/without_me_cover.jpg',
    songPath: 'music_files/Halsey - Without Me.mp3',
  ),
  Song(
    songIndex: 2,
    songName: 'Chandelier - Sia',
    songArtistName: 'Sia',
    songCoverImage: 'assets/music_covers/chandelier_cover.jpg',
    songPath: 'music_files/Sia - Chandelier.mp3',
  ),
  Song(
    songIndex: 3,
    songName: 'Believer - Imagine Dragons',
    songArtistName: 'Imagine Dragons',
    songCoverImage: 'assets/music_covers/believer_cover.jpg',
    songPath: 'music_files/Imagine Dragons - Believer (Lyrics).mp3',
  ),
  Song(
    songIndex: 4,
    songName: 'Genius - LSD ft. Sia, Diplo, Labrinth',
    songArtistName: 'LSD ft. Sia, Diplo, Labrinth',
    songCoverImage: 'assets/music_covers/genius_cover.jpg',
    songPath: 'music_files/LSD - Genius ft. Sia, Diplo, Labrinth.mp3',
  ),
  Song(
    songIndex: 5,
    songName: 'At My Worst (Remix) - Pink Sweat\$ ft. Kehlani',
    songArtistName: 'Pink Sweat\$ ft. Kehlani',
    songCoverImage: 'assets/music_covers/at_my_worst_cover.jpg',
    songPath:
        'music_files/Pink Sweat\$ - At My Worst (Remix) (Lyrics) ft. Kehlani.mp3',
  ),
  Song(
    songIndex: 6,
    songName: 'death bed (coffee for your head) - Powfu ft. beabadoobee',
    songArtistName: 'Powfu ft. beabadoobee',
    songCoverImage: 'assets/music_covers/death_bed_cover.png',
    songPath:
        'music_files/Powfu - death bed (coffee for your head) (Lyrics) ft. beabadoobee.mp3',
  ),
  Song(
    songIndex: 7,
    songName: 'Dandelions - Ruth B.',
    songArtistName: 'Ruth B.',
    songCoverImage: 'assets/music_covers/dandelions_cover.jpg',
    songPath: 'music_files/Ruth B. - Dandelions (Official Lyric Video).mp3',
  ),
  Song(
    songIndex: 8,
    songName: 'Sapphire - Ed Sheeran ft Arijit Singh',
    songArtistName: 'Ed Sheeran ft Arijit Singh',
    songCoverImage: 'assets/music_covers/sapphire_cover.jpg',
    songPath: 'music_files/Sapphire - (Raag.Fm).mp3',
  ),
];
