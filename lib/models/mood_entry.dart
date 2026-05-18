import 'package:flutter/material.dart';

enum MoodType { happy, neutral, sad }

extension MoodTypeMetadata on MoodType {
  String get label {
    switch (this) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.neutral:
        return 'Neutral';
      case MoodType.sad:
        return 'Sad';
    }
  }

  String get subtitle {
    switch (this) {
      case MoodType.happy:
        return 'Bright, open, and energized';
      case MoodType.neutral:
        return 'Steady, calm, and balanced';
      case MoodType.sad:
        return 'Quiet, low, and reflective';
    }
  }

  Color get accentColor {
    switch (this) {
      case MoodType.happy:
        return const Color(0xFFE8A106);
      case MoodType.neutral:
        return const Color(0xFF5E7A93);
      case MoodType.sad:
        return const Color(0xFF2E5D9F);
    }
  }
}

class MoodEntry {
  MoodEntry({required this.id, required this.mood, required this.date});

  final String id;
  final MoodType mood;
  final DateTime date;

  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      id: json['id'] as String,
      mood: MoodType.values.firstWhere(
        (mood) => mood.name == json['mood'],
        orElse: () => MoodType.neutral,
      ),
      date: DateTime.parse(json['date'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'mood': mood.name,
      'date': date.toIso8601String(),
    };
  }
}
