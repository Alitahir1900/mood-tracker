import 'package:flutter/material.dart';

import '../models/mood_entry.dart';
import '../state/mood_controller.dart';
import '../widgets/mood_face_painter.dart';
import '../widgets/timeline_entry_card.dart';

class MoodTrackerScreen extends StatelessWidget {
  const MoodTrackerScreen({super.key, required this.controller});

  final MoodController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (BuildContext context, Widget? child) {
        return Scaffold(
          backgroundColor: const Color(0xFFF6F2EC),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: controller.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          'Mood Tracker',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            color: Color(0xFF1D252D),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Tap how you feel. Your last 7 moods stay in your timeline.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF4E5963),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: MoodType.values
                              .map(
                                (MoodType mood) => _MoodLogButton(
                                  mood: mood,
                                  onTap: () => controller.logMood(mood),
                                ),
                              )
                              .toList(growable: false),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          'Last 7 Entries',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1D252D),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: controller.entries.isEmpty
                              ? const _EmptyTimelineState()
                              : ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: controller.entries.length,
                                  separatorBuilder:
                                      (BuildContext context, int index) {
                                        return const SizedBox(width: 12);
                                      },
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                        final MoodEntry entry =
                                            controller.entries[index];

                                        return TimelineEntryCard(
                                          entry: entry,
                                          shouldAnimate:
                                              controller.animatedEntryId ==
                                              entry.id,
                                          animationNonce:
                                              controller.animationNonce,
                                          onTap: () =>
                                              controller.replayEntry(entry.id),
                                        );
                                      },
                                ),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _MoodLogButton extends StatelessWidget {
  const _MoodLogButton({required this.mood, required this.onTap});

  final MoodType mood;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color accent = mood.accentColor;

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Container(
          width: 156,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: accent.withValues(alpha: 0.45), width: 2),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: accent.withValues(alpha: 0.2),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
            gradient: LinearGradient(
              colors: <Color>[accent.withValues(alpha: 0.2), Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: <Widget>[
              MoodFace(mood: mood, accentColor: accent, size: 42),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  mood.label,
                  style: TextStyle(
                    color: accent,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyTimelineState extends StatelessWidget {
  const _EmptyTimelineState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFD3DCE5), width: 2),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Icon(Icons.timeline, size: 44, color: Color(0xFF7C8B99)),
          SizedBox(height: 10),
          Text(
            'No entries yet',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 6),
          Text(
            'Tap a mood above to add your first entry.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Color(0xFF617180)),
          ),
        ],
      ),
    );
  }
}
