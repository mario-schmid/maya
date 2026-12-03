library;

import 'package:alarm/alarm.dart';

final Map<int, DateTime> _snoozedAt = <int, DateTime>{};
final Map<int, AlarmSettings> _snoozedSettings = <int, AlarmSettings>{};

const Duration _snoozeGuardWindow = Duration(seconds: 10);

/// Marks [alarmId] as snoozed until [snoozedSettings] rings.
void markAlarmSnoozed(int alarmId, AlarmSettings snoozedSettings) {
  _snoozedAt[alarmId] = DateTime.now();
  _snoozedSettings[alarmId] = snoozedSettings;
}

bool wasAlarmSnoozedRecently(int alarmId) {
  final DateTime? snoozedAt = _snoozedAt[alarmId];
  if (snoozedAt == null) return false;

  if (DateTime.now().difference(snoozedAt) > _snoozeGuardWindow) {
    _snoozedAt.remove(alarmId);
    _snoozedSettings.remove(alarmId);
    return false;
  }

  return true;
}

AlarmSettings? snoozedSettingsFor(int alarmId) {
  if (!wasAlarmSnoozedRecently(alarmId)) return null;
  return _snoozedSettings[alarmId];
}

void clearAlarmSnoozed(int alarmId) {
  _snoozedAt.remove(alarmId);
  _snoozedSettings.remove(alarmId);
}
