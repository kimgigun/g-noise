import '../../domain/models/track.dart';

/// All available tracks in the library
class MockLibrary {
  static const List<Track> ambienceTracks = [
    Track(
      id: 'stream',
      name: 'Stream',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/stream.ogg',
    ),
    Track(
      id: 'rain',
      name: 'Rain',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/rain_normal.ogg',
    ),
    Track(
      id: 'wind',
      name: 'Wind',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/wind_smooth.ogg',
    ),
    Track(
      id: 'waves',
      name: 'Waves',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/ocean-waves.ogg',
    ),
    Track(
      id: 'forest',
      name: 'Forest',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/birds-in-the-forest.ogg',
    ),
    Track(
      id: 'fire',
      name: 'Fire',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/fire.ogg',
    ),
    Track(
      id: 'cafe',
      name: 'Cafe',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/cafe.ogg',
    ),
    Track(
      id: 'train',
      name: 'Train',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/train.ogg',
    ),
    Track(
      id: 'city',
      name: 'City',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/city.ogg',
    ),
    Track(
      id: 'keyboard',
      name: 'Keyboard',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/keyboard.ogg',
    ),
    Track(
      id: 'summer_evening',
      name: 'Summer Night',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/summer_evening.ogg',
    ),
    Track(
      id: 'night_bug',
      name: 'Bugs',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/nightBug.ogg',
    ),
    Track(
      id: 'bird',
      name: 'Bird',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/bird.ogg',
    ),
    Track(
      id: 'meditation',
      name: 'Meditation',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/meditaion.ogg',
    ),
    Track(
      id: 'lullaby1',
      name: 'Lullaby 1',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/lullaby1.ogg',
    ),
    Track(
      id: 'lullaby2',
      name: 'Lullaby 2',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/lullaby2.ogg',
    ),
    Track(
      id: 'lullaby3',
      name: 'Lullaby 3',
      category: TrackCategory.ambience,
      assetPath: 'assets/sounds/lullaby3.ogg',
    ),
  ];

  static List<Track> get allTracks => [...ambienceTracks];

  static Track? getTrackById(String id) {
    try {
      return allTracks.firstWhere((track) => track.id == id);
    } catch (_) {
      return null;
    }
  }
}
