import 'package:flutter/foundation.dart';

import '../models/mood_entry.dart';
import '../services/mood_storage.dart';

class MoodController extends ChangeNotifier {
  MoodController(this._storage);

  final MoodStorage _storage;

  bool _isLoading = true;
  List<MoodEntry> _entries = <MoodEntry>[];
  String? _animatedEntryId;
  int _animationNonce = 0;

  bool get isLoading => _isLoading;

  List<MoodEntry> get entries => List<MoodEntry>.unmodifiable(_entries);

  String? get animatedEntryId => _animatedEntryId;

  int get animationNonce => _animationNonce;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    final List<MoodEntry> loaded = await _storage.loadEntries();
    _entries = _keepLastSeven(loaded);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> logMood(MoodType mood) async {
    final MoodEntry entry = MoodEntry(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      mood: mood,
      date: DateTime.now(),
    );

    _entries = _keepLastSeven(<MoodEntry>[entry, ..._entries]);
    await _storage.saveEntries(_entries);
    notifyListeners();
  }

  void replayEntry(String entryId) {
    _animatedEntryId = entryId;
    _animationNonce++;
    notifyListeners();
  }

  List<MoodEntry> _keepLastSeven(List<MoodEntry> entries) {
    final List<MoodEntry> sorted = List<MoodEntry>.from(entries)
      ..sort((MoodEntry a, MoodEntry b) => b.date.compareTo(a.date));

    if (sorted.length <= 7) {
      return sorted;
    }

    return sorted.take(7).toList(growable: false);
  }
}
