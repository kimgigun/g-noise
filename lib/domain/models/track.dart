/// Track category enumeration
enum TrackCategory {
  noise,
  ambience,
}

/// Represents a single audio track
class Track {
  final String id;
  final String name;
  final TrackCategory category;
  final double volume;
  final String? assetPath;

  const Track({
    required this.id,
    required this.name,
    required this.category,
    this.volume = 0.5,
    this.assetPath,
  });

  Track copyWith({
    String? id,
    String? name,
    TrackCategory? category,
    double? volume,
    String? assetPath,
  }) {
    return Track(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      volume: (volume ?? this.volume).clamp(0.0, 1.0),
      assetPath: assetPath ?? this.assetPath,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Track && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
