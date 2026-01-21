import 'track.dart';

/// Maximum number of tracks allowed in a preset
const int maxTracksPerPreset = 4;

/// Represents a collection of tracks as a preset
class Preset {
  final String id;
  final String name;
  final List<Track> tracks;
  final bool isBuiltIn;

  const Preset({
    required this.id,
    required this.name,
    required this.tracks,
    this.isBuiltIn = false,
  });

  /// Returns true if more tracks can be added
  bool get canAddTrack => tracks.length < maxTracksPerPreset;

  Preset copyWith({
    String? id,
    String? name,
    List<Track>? tracks,
    bool? isBuiltIn,
  }) {
    return Preset(
      id: id ?? this.id,
      name: name ?? this.name,
      tracks: tracks ?? this.tracks,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Preset && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
