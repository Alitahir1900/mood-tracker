import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/mood_entry.dart';

class MoodStorage {
  static const String _storageKey = 'mood_entries';

  Future<List<MoodEntry>> loadEntries() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String? rawEntries = preferences.getString(_storageKey);

    if (rawEntries == null || rawEntries.isEmpty) {
      return <MoodEntry>[];
    }

    final List<dynamic> decoded = jsonDecode(rawEntries) as List<dynamic>;
    return decoded
        .whereType<Map<String, dynamic>>()
        .map(MoodEntry.fromJson)
        .toList(growable: false);
  }

  Future<void> saveEntries(List<MoodEntry> entries) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      entries.map((MoodEntry entry) => entry.toJson()).toList(growable: false),
    );
    await preferences.setString(_storageKey, encoded);
  }
}
