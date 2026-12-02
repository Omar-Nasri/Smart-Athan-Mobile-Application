import 'offset_direction.dart';
import 'prayer.dart';
import 'sound_ref.dart';
import 'week_days.dart';

/// A user-defined alert, "N minutes before/after the Athan of a prayer".
class CustomAlert {
  const CustomAlert({
    required this.id,
    required this.name,
    required this.prayer,
    required this.direction,
    required this.minutes,
    required this.days,
    required this.sound,
    required this.enabled,
  });

  static const int minMinutes = 0;
  static const int maxMinutes = 180;

  /// 0 for an alert that has not been saved yet.
  final int id;
  final String name;
  final Prayer prayer;
  final OffsetDirection direction;
  final int minutes;
  final WeekDays days;
  final SoundRef sound;
  final bool enabled;

  /// Signed offset from the prayer time.
  Duration get offset =>
      Duration(minutes: direction == OffsetDirection.before ? -minutes : minutes);

  CustomAlert copyWith({
    int? id,
    String? name,
    Prayer? prayer,
    OffsetDirection? direction,
    int? minutes,
    WeekDays? days,
    SoundRef? sound,
    bool? enabled,
  }) =>
      CustomAlert(
        id: id ?? this.id,
        name: name ?? this.name,
        prayer: prayer ?? this.prayer,
        direction: direction ?? this.direction,
        minutes: minutes ?? this.minutes,
        days: days ?? this.days,
        sound: sound ?? this.sound,
        enabled: enabled ?? this.enabled,
      );
}
