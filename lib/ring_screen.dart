import 'dart:async';

import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../methods/alarm_snooze_guard.dart';
import '../methods/deactivate_alarm.dart';
import '../providers/mayadata.dart';

class AlarmRingScreen extends StatelessWidget {
  final Color mainColor;
  final ImageProvider backgroundImage;
  final int alarmSnoozeIndex;
  final AlarmSettings alarmSettings;

  const AlarmRingScreen({
    super.key,
    required this.mainColor,
    required this.backgroundImage,
    required this.alarmSnoozeIndex,
    required this.alarmSettings,
  });

  Future<void> _snooze(BuildContext context) async {
    final DateTime now = DateTime.now();
    final AlarmSettings snoozedSettings = alarmSettings.copyWith(
      dateTime: DateTime(
        now.year,
        now.month,
        now.day,
        now.hour,
        now.minute,
        0,
        0,
      ).add(
        alarmSettings.androidSnoozeDuration ??
            Duration(minutes: alarmSnoozeIndex + 1), //FIXME: fallback in späterem release möglicherweise entfernen (erstellt: 07.15.5154), da nur für alte alarme gültig
      ),
    );
    final int alarmId = alarmSettings.id;
    final MayaData data = Provider.of<MayaData>(context, listen: false);

    // A snooze keeps the alarm armed, so the switch must stay on. The guard
    // also protects it from the delayed stop report of the same-id re-set.
    markAlarmSnoozed(alarmId, snoozedSettings);

    try {
      await Alarm.set(alarmSettings: snoozedSettings);
    } on Object {
      clearAlarmSnoozed(alarmId);
      if (!context.mounted) return;
      await deactivateAlarmById(context, alarmId);
      if (context.mounted) Navigator.pop(context);
      return;
    }

    await setAlarmActiveState(data, alarmId, true);

    if (context.mounted) Navigator.pop(context);

    // The stop of the ringing alarm is reported asynchronously and can remove
    // the record Alarm.set() has just saved. Re-store it once the callbacks
    // have settled – the alarm itself is still armed natively.
    unawaited(_repairSnoozedAlarm(snoozedSettings));
  }

  Future<void> _repairSnoozedAlarm(AlarmSettings snoozedSettings) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    if (await Alarm.getAlarm(snoozedSettings.id) != null) return;

    try {
      await Alarm.set(alarmSettings: snoozedSettings);
    } on Object {
      // Leave the guard in place so the listener does not switch the alarm off
      // for a record that could not be restored right now.
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(statusBarIconBrightness: Brightness.light),
      child: Scaffold(
        body: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(image: backgroundImage, fit: BoxFit.cover),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Text(
                    alarmSettings.notificationSettings.title,
                    style: const TextStyle(color: Colors.white, fontSize: 22),
                  ),
                  Text(
                    alarmSettings.notificationSettings.body,
                    style: const TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                ],
              ),
              SizedBox(height: 160),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RawMaterialButton(
                    onPressed: () {
                      Alarm.stop(alarmSettings.id).then(
                        (_) => context.mounted ? Navigator.pop(context) : null,
                      );
                      deactivateAlarmById(context, alarmSettings.id);
                    },
                    child: const Text(
                      "Stop",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  RawMaterialButton(
                    onPressed: () => _snooze(context),
                    child: const Text(
                      "Snooze",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
