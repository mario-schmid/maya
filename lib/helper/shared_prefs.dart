import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  static Future<bool> removeKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(key)) {
      return await prefs.remove(key);
    }
    return false;
  }

  static Future<bool> versionChanged(String currentVersion) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'version';
    String? lastSavedVersion = prefs.getString(key);

    if (lastSavedVersion != null) {
      if (lastSavedVersion != currentVersion) {
        await saveVersion(currentVersion);
        return true;
      } else {
        return false;
      }
    } else {
      await saveVersion(currentVersion);
      return false;
    }
  }

  static Future<bool> saveVersion(String currentVersion) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'version';
    return await prefs.setString(key, currentVersion);
  }

  static Future<String> readHelpIcon() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'helpicon';
    return prefs.getString(key) ?? 'true';
  }

  static Future<bool> saveHelpIcon(String isHelpIcon) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'helpicon';
    return await prefs.setString(key, isHelpIcon);
  }

  static Future<String> readLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'language';
    return prefs.getString(key) ?? 'en_GB';
  }

  static Future<bool> saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'language';
    return await prefs.setString(key, language);
  }

  static Future<String> readTimeFormat() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'timeformat';
    return prefs.getString(key) ?? 'h:mm a';
  }

  static Future<bool> saveTimeFormat(String timeFormat) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'timeformat';
    return await prefs.setString(key, timeFormat);
  }

  static Future<String> readMainColor() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'mainColor';
    return prefs.getString(key) ?? '0xff8800ff';
  }

  static Future<bool> saveMainColor(String mainColor) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'mainColor';
    return await prefs.setString(key, mainColor);
  }

  static Future<String> readThemeNahuales() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'themeNahuales';
    return prefs.getString(key) ?? 'default';
  }

  static Future<bool> saveThemeNahuales(String themeNahuales) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'themeNahuales';
    return await prefs.setString(key, themeNahuales);
  }

  static Future<bool> deleteMainColor() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove('mainColor');
  }

  static Future<ImageProvider> readBgFilePath() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'bgFilePath';
    String bgFilePath = prefs.getString(key) ?? 'assets/images/leaves.jpg';
    if (!await File(bgFilePath).exists()) {
      return const AssetImage('assets/images/leaves.jpg');
    } else {
      return FileImage(File(bgFilePath));
    }
  }

  static Future<bool> saveBgFilePath(String bgFilePath) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'bgFilePath';
    return await prefs.setString(key, bgFilePath);
  }

  static Future<bool> deleteBgImagePath() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove('bgFilePath');
  }

  static Future<bool> saveCustomAlarmSoundPath(
    String customAlarmSoundPath,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'customAlarmSoundPath';
    return await prefs.setString(key, customAlarmSoundPath);
  }

  static Future<String> readCustomAlarmSoundPath() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'customAlarmSoundPath';
    String customAlarmSoundPath = prefs.getString(key) ?? '';
    if (customAlarmSoundPath != '' &&
        !await File(customAlarmSoundPath).exists()) {
      await saveAlarmSoundIndex('0');
      return '';
    } else {
      return customAlarmSoundPath;
    }
  }

  static Future<bool> saveAlarmSoundIndex(String alarmSoundIndex) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSoundIndex';
    return await prefs.setString(key, alarmSoundIndex);
  }

  static Future<String> readAlarmSoundIndex() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSoundIndex';
    return prefs.getString(key) ?? '0';
  }

  static Future<bool> saveGlobalAlarmSoundVolume(
    String globalAlarmSoundVolume,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'globalAlarmSoundVolume';
    return await prefs.setString(key, globalAlarmSoundVolume.toString());
  }

  static Future<String> readGlobalAlarmSoundVolume() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'globalAlarmSoundVolume';
    return prefs.getString(key) ?? '60';
  }

  static Future<bool> saveAlarmSnoozeIndex(int alarmSnoozeIndex) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSnoozeIndex';
    return await prefs.setInt(key, alarmSnoozeIndex);
  }

  static Future<int> readAlarmSnoozeIndex() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSnoozeIndex';
    return prefs.getInt(key) ?? 4;
  }

  // TODO: remove at 01.06.2026
  static Future<bool> deleteAdjustDatabase() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'databaseAdjustment';
    if (prefs.containsKey(key)) {
      return await prefs.remove(key);
    }
    return false;
  }
}
