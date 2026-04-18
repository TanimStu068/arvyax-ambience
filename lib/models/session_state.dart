class SessionState {
  final String? ambienceId;
  final String? ambienceTitle;
  final int? duration;
  final int? elapsedSeconds;
  final bool isPlaying;
  final bool isActive;

  SessionState({
    this.ambienceId,
    this.ambienceTitle,
    this.duration,
    this.elapsedSeconds,
    this.isPlaying = false,
    this.isActive = false,
  });

  SessionState copyWith({
    String? ambienceId,
    String? ambienceTitle,
    int? duration,
    int? elapsedSeconds,
    bool? isPlaying,
    bool? isActive,
  }) {
    return SessionState(
      ambienceId: ambienceId ?? this.ambienceId,
      ambienceTitle: ambienceTitle ?? this.ambienceTitle,
      duration: duration ?? this.duration,
      elapsedSeconds: elapsedSeconds ?? this.elapsedSeconds,
      isPlaying: isPlaying ?? this.isPlaying,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ambienceId': ambienceId,
      'ambienceTitle': ambienceTitle,
      'duration': duration,
      'elapsedSeconds': elapsedSeconds,
      'isPlaying': isPlaying,
      'isActive': isActive,
    };
  }

  factory SessionState.fromJson(Map<String, dynamic> json) {
    return SessionState(
      ambienceId: json['ambienceId'],
      ambienceTitle: json['ambienceTitle'],
      duration: json['duration'],
      elapsedSeconds: json['elapsedSeconds'],
      isPlaying: json['isPlaying'] ?? false,
      isActive: json['isActive'] ?? false,
    );
  }
}
