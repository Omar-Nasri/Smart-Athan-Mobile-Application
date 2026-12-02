/// The five daily prayers, in chronological order.
///
/// [name] (fajr, dhuhr…) is the value stored in the database. [engineCode]
/// (FAJR, DHUHR…) is the value sent to the Kotlin engine through Pigeon.
enum Prayer {
  fajr,
  dhuhr,
  asr,
  maghrib,
  isha;

  String get engineCode => name.toUpperCase();

  static Prayer fromEngineCode(String code) =>
      Prayer.values.firstWhere((p) => p.engineCode == code,
          orElse: () => throw ArgumentError.value(code, 'code', 'Unknown prayer'));
}
