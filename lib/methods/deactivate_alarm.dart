import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../database_handler.dart';
import '../data/maya_alarm.dart';
import '../data/maya_day.dart';
import '../providers/mayadata.dart';

Future<void> deactivateAlarmById(BuildContext context, int alarmId) async {
  await setAlarmActiveById(context, alarmId, false);
}

/// Sets the alarm with [alarmId] to [isActive] in [MayaData] (memory) and in
/// the database.
Future<void> setAlarmActiveById(
  BuildContext context,
  int alarmId,
  bool isActive,
) async {
  final MayaData data = Provider.of<MayaData>(context, listen: false);
  await setAlarmActiveState(data, alarmId, isActive);
}

Future<void> setAlarmActiveState(
  MayaData data,
  int alarmId,
  bool isActive,
) async {
  for (final MapEntry<int, Map<int, Day>> yearEntry in data.mayaData.entries) {
    for (final MapEntry<int, Day> dayEntry in yearEntry.value.entries) {
      final List<MayaAlarm> alarmList = dayEntry.value.alarmList;

      for (int k = 0; k < alarmList.length; k++) {
        if (alarmList[k].alarmSettings.id != alarmId) continue;
        if (alarmList[k].isActive == isActive) continue;

        data.setIsActive(yearEntry.key, dayEntry.key, k, isActive);

        await DatabaseHandlerAlarms().updateAlarmIsActive(
          yearEntry.key,
          dayEntry.key,
          k,
          isActive,
        );
      }
    }
  }
}
