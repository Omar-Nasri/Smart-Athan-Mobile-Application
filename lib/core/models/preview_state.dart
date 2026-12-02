/// State of the in-app preview player (not the scheduled playback).
class PreviewState {
  const PreviewState({this.soundId, this.isPlaying = false, this.position = Duration.zero, this.duration});

  static const PreviewState idle = PreviewState();

  /// The sound being previewed, if any.
  final int? soundId;
  final bool isPlaying;
  final Duration position;
  final Duration? duration;
}
