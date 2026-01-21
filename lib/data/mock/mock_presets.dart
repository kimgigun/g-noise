import '../../domain/models/preset.dart';
import '../../domain/models/track.dart';

/// Built-in presets
class MockPresets {
  static const Preset focus = Preset(
    id: 'focus',
    name: 'Focus',
    isBuiltIn: true,
    tracks: [
      Track(
        id: 'brown_noise',
        name: 'Brown Noise',
        category: TrackCategory.noise,
        volume: 0.6,
      ),
      Track(
        id: 'keyboard',
        name: 'Keyboard',
        category: TrackCategory.ambience,
        volume: 0.3,
      ),
    ],
  );

  static const Preset sleep = Preset(
    id: 'sleep',
    name: 'Sleep',
    isBuiltIn: true,
    tracks: [
      Track(
        id: 'pink_noise',
        name: 'Pink Noise',
        category: TrackCategory.noise,
        volume: 0.5,
      ),
      Track(
        id: 'rain',
        name: 'Rain',
        category: TrackCategory.ambience,
        volume: 0.4,
      ),
    ],
  );

  static const Preset calm = Preset(
    id: 'calm',
    name: 'Calm',
    isBuiltIn: true,
    tracks: [
      Track(
        id: 'brown_noise',
        name: 'Brown Noise',
        category: TrackCategory.noise,
        volume: 0.4,
      ),
      Track(
        id: 'wind',
        name: 'Wind',
        category: TrackCategory.ambience,
        volume: 0.5,
      ),
    ],
  );

  static const Preset meditate = Preset(
    id: 'meditate',
    name: 'Meditate',
    isBuiltIn: true,
    tracks: [
      Track(
        id: 'pink_noise',
        name: 'Pink Noise',
        category: TrackCategory.noise,
        volume: 0.3,
      ),
      Track(
        id: 'forest',
        name: 'Forest',
        category: TrackCategory.ambience,
        volume: 0.6,
      ),
    ],
  );

  static const List<Preset> builtInPresets = [
    focus,
    sleep,
    calm,
    meditate,
  ];

  /// User presets (empty for MVP)
  static List<Preset> userPresets = [];
}
