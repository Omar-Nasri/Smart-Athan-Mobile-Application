/// A set of weekdays stored as a 7-bit mask.
///
/// Bit `weekday - 1` is set for each selected day, using Dart's numbering
/// ([DateTime.monday] = 1 … [DateTime.sunday] = 7). The picker shows the week
/// starting on Saturday ([displayOrder]), as required by FR-D4.
class WeekDays {
  const WeekDays(this.mask)
      : assert(mask >= 0 && mask <= allMask, 'mask must fit in 7 bits');

  factory WeekDays.of(Iterable<int> weekdays) {
    var mask = 0;
    for (final d in weekdays) {
      RangeError.checkValueInInterval(d, DateTime.monday, DateTime.sunday, 'weekday');
      mask |= 1 << (d - 1);
    }
    return WeekDays(mask);
  }

  static const int allMask = 0x7F;
  static const WeekDays none = WeekDays(0);
  static const WeekDays all = WeekDays(allMask);

  /// Saturday first, as shown in the alert editor.
  static const List<int> displayOrder = [
    DateTime.saturday,
    DateTime.sunday,
    DateTime.monday,
    DateTime.tuesday,
    DateTime.wednesday,
    DateTime.thursday,
    DateTime.friday,
  ];

  final int mask;

  bool contains(int weekday) => mask & (1 << (weekday - 1)) != 0;

  WeekDays toggle(int weekday) => WeekDays(mask ^ (1 << (weekday - 1)));

  bool get isEmpty => mask == 0;
  bool get isAll => mask == allMask;

  /// Selected days in [displayOrder].
  List<int> get days => [for (final d in displayOrder) if (contains(d)) d];

  @override
  bool operator ==(Object other) => other is WeekDays && other.mask == mask;

  @override
  int get hashCode => mask.hashCode;

  @override
  String toString() => 'WeekDays($days)';
}
