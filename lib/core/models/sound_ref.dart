/// An imported audio file (Athan or alert sound) as shown in the UI.
///
/// [filePath] always points into the app's private audio directory; the
/// original file chosen by the user is never referenced (FR-A7, D-06).
class SoundRef {
  const SoundRef({
    required this.id,
    required this.displayName,
    required this.filePath,
    required this.sizeBytes,
    this.durationMs,
    this.exists = true,
  });

  final int id;
  final String displayName;
  final String filePath;
  final int sizeBytes;
  final int? durationMs;

  /// False when the private copy has disappeared from disk.
  final bool exists;

  SoundRef copyWith({bool? exists}) => SoundRef(
        id: id,
        displayName: displayName,
        filePath: filePath,
        sizeBytes: sizeBytes,
        durationMs: durationMs,
        exists: exists ?? this.exists,
      );
}
