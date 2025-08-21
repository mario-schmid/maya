import 'dart:io';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {
  void removeKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(key);
  }

  Future<bool> versionChanged(String currentVersion) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'version';
    String? lastSavedVersion = prefs.getString(key);

    if (lastSavedVersion != null) {
      if (lastSavedVersion != currentVersion) {
        saveVersion(currentVersion);
        return true;
      } else {
        return false;
      }
    } else {
      saveVersion(currentVersion);
      return false;
    }
  }

  void saveVersion(String currentVersion) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'version';
    prefs.setString(key, currentVersion);
  }

  Future<String> readLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'language';
    return prefs.getString(key) ?? 'en_GB';
  }

  void saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'language';
    prefs.setString(key, language);
  }

  Future<String> readTimeFormat() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'timeformat';
    return prefs.getString(key) ?? 'h:mm a';
  }

  void saveTimeFormat(String timeFormat) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'timeformat';
    prefs.setString(key, timeFormat);
  }

  Future<String> readMainColor() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'mainColor';
    return prefs.getString(key) ?? '0xff8800ff';
  }

  void saveMainColor(String mainColor) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'mainColor';
    prefs.setString(key, mainColor);
  }

  void deleteMainColor() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('mainColor');
  }

  Future<ImageProvider> readBgFilePath() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'bgFilePath';
    String bgFilePath = prefs.getString(key) ?? 'assets/images/leaves.jpg';
    if (!await File(bgFilePath).exists()) {
      return const AssetImage('assets/images/leaves.jpg');
    } else {
      return FileImage(File(bgFilePath));
    }
  }

  void saveBgFilePath(String bgFilePath) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'bgFilePath';
    prefs.setString(key, bgFilePath);
  }

  void deleteBgImagePath() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('bgFilePath');
  }

  void saveCustomAlarmSoundPath(String customAlarmSoundPath) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'customAlarmSoundPath';
    prefs.setString(key, customAlarmSoundPath);
  }

  Future<String> readCustomAlarmSoundPath() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'customAlarmSoundPath';
    String customAlarmSoundPath = prefs.getString(key) ?? '';
    if (customAlarmSoundPath != '' &&
        !await File(customAlarmSoundPath).exists()) {
      saveAlarmSoundIndex('0');
      return '';
    } else {
      return customAlarmSoundPath;
    }
  }

  void saveAlarmSoundIndex(String alarmSoundIndex) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSoundIndex';
    prefs.setString(key, alarmSoundIndex);
  }

  Future<String> readAlarmSoundIndex() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSoundIndex';
    return prefs.getString(key) ?? '0';
  }

  void saveGlobalAlarmSoundVolume(String globalAlarmSoundVolume) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'globalAlarmSoundVolume';
    prefs.setString(key, globalAlarmSoundVolume.toString());
  }

  Future<String> readGlobalAlarmSoundVolume() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'globalAlarmSoundVolume';
    return prefs.getString(key) ?? '60';
  }

  void saveAlarmSnoozeIndex(String alarmSnoozeIndex) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSnoozeIndex';
    prefs.setString(key, alarmSnoozeIndex);
  }

  Future<String> readAlarmSnoozeIndex() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'alarmSnoozeIndex';
    return prefs.getString(key) ?? '1';
  }

  // NOTE: this code is for database adjustments
  Future<String> readAdjustDatabase() async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'databaseAdjustment';
    return prefs.getString(key) ?? 'true';
  }

  // NOTE: this code is for database adjustments
  void saveAdjustDatabase(String adjustDatabase) async {
    final prefs = await SharedPreferences.getInstance();
    const key = 'databaseAdjustment';
    prefs.setString(key, adjustDatabase);
  }
}
