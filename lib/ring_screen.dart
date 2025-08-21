import 'package:alarm/alarm.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../database_handler.dart';
import '../globals.dart';
import '../providers/mayadata.dart';

class AlarmRingScreen extends StatelessWidget {
  final Color mainColor;
  final ImageProvider backgroundImage;
  final String alarmSnoozeIndex;
  final AlarmSettings alarmSettings;

  const AlarmRingScreen({
    super.key,
    required this.mainColor,
    required this.backgroundImage,
    required this.alarmSnoozeIndex,
    required this.alarmSettings,
  });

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
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
              SizedBox(height: 160),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RawMaterialButton(
                    onPressed: () {
                      final now = DateTime.now();
                      Alarm.set(
                        alarmSettings: alarmSettings.copyWith(
                          dateTime:
                              DateTime(
                                now.year,
                                now.month,
                                now.day,
                                now.hour,
                                now.minute,
                                0,
                                0,
                              ).add(
                                Duration(
                                  minutes: int.parse(alarmSnoozeIndex) + 1,
                                ),
                              ),
                        ),
                      ).then(
                        (_) => context.mounted ? Navigator.pop(context) : null,
                      );
                    },
                    child: const Text(
                      "Snooze",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  RawMaterialButton(
                    onPressed: () {
                      Alarm.stop(alarmSettings.id).then(
                        (_) => context.mounted ? Navigator.pop(context) : null,
                      );
                      setIsActive(context, alarmSettings.id);
                    },
                    child: const Text(
                      "Stop",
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

  void setIsActive(BuildContext context, int id) {
    String strId = id.toString().padLeft(10, '0');
    String strYearIndex = strId.substring(0, 3);
    String strDayIndex = strId.substring(3, 6);

    int yearIndex = 5141 + int.parse(strYearIndex);
    int dayIndex = int.parse(strDayIndex);
    int k = 0;
    for (
      k = 0;
      k < MayaData().mayaData[yearIndex]![dayIndex]!.alarmList.length;
      k++
    ) {
      if (MayaData()
                  .mayaData[yearIndex]![dayIndex]!
                  .alarmList[k]
                  .alarmSettings !=
              null &&
          MayaData()
                  .mayaData[yearIndex]![dayIndex]!
                  .alarmList[k]
                  .alarmSettings!
                  .id ==
              id) {
        MayaData().mayaData[yearIndex]![dayIndex]!.alarmList[k].isActive =
            false;
        Provider.of<MayaData>(
          context,
          listen: false,
        ).setIsActive(yearIndex, dayIndex, k, false);

        int elementIndex = 0;
        for (
          int i = 0;
          i < Globals().arrayIndex[yearIndex]![dayIndex]![2].length;
          i++
        ) {
          if (Globals().arrayIndex[yearIndex]![dayIndex]![2][i] == 3 &&
              Globals().arrayIndex[yearIndex]![dayIndex]![3][i] == k) {
            elementIndex = Globals().arrayIndex[yearIndex]![dayIndex]![4][i];
          }
        }
        DatabaseHandlerAlarms().updateAlarmIsActive(
          yearIndex,
          dayIndex,
          elementIndex,
          false,
        );
      }
    }
  }
}
