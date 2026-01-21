import '../../domain/models/track.dart';

/// All available tracks in the library
class MockLibrary {
  static const List<Track> noiseTracks = [
    Track(
      id: 'white_noise',
      name: 'White Noise',
      category: TrackCategory.noise,
    ),
    Track(
      id: 'pink_noise',
      name: 'Pink Noise',
      category: TrackCategory.noise,
    ),
    Track(
      id: 'brown_noise',
      name: 'Brown Noise',
      category: TrackCategory.noise,
    ),
  ];

  static const List<Track> ambienceTracks = [
    Track(
      id: 'rain',
      name: 'Rain',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'wind',
      name: 'Wind',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'waves',
      name: 'Waves',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'forest',
      name: 'Forest',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'fire',
      name: 'Fire',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'cafe',
      name: 'Cafe',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'train',
      name: 'Train',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'fan',
      name: 'Fan',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'city',
      name: 'City',
      category: TrackCategory.ambience,
    ),
    Track(
      id: 'keyboard',
      name: 'Keyboard',
      category: TrackCategory.ambience,
    ),
  ];

  static List<Track> get allTracks => [...noiseTracks, ...ambienceTracks];

  static Track? getTrackById(String id) {
    try {
      return allTracks.firstWhere((track) => track.id == id);
    } catch (_) {
      return null;
    }
  }
}
