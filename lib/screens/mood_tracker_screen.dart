import 'dart:ui';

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
        final MoodType latestMood = controller.entries.isEmpty
            ? MoodType.neutral
            : controller.entries.first.mood;

        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(-0.72, -0.95),
                radius: 1.25,
                colors: <Color>[
                  Color(0xFFFFF3D8),
                  Color(0xFFF7F2EA),
                  Color(0xFFE4EBFF),
                ],
                stops: <double>[0.0, 0.58, 1.0],
              ),
            ),
            child: Stack(
              children: <Widget>[
                const _BackdropOrbs(),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1200),
                        child: controller.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    _HeaderSection(controller: controller),
                                    const SizedBox(height: 18),
                                    LayoutBuilder(
                                      builder:
                                          (
                                            BuildContext context,
                                            BoxConstraints constraints,
                                          ) {
                                            final bool wide =
                                                constraints.maxWidth > 940;

                                            if (wide) {
                                              return Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.stretch,
                                                children: <Widget>[
                                                  Expanded(
                                                    child: _MoodPanel(
                                                      controller: controller,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 18),
                                                  SizedBox(
                                                    width: 330,
                                                    child: _StatusPanel(
                                                      latestMood: latestMood,
                                                      entryCount: controller
                                                          .entries
                                                          .length,
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }

                                            return Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: <Widget>[
                                                _MoodPanel(
                                                  controller: controller,
                                                ),
                                                const SizedBox(height: 18),
                                                _StatusPanel(
                                                  latestMood: latestMood,
                                                  entryCount:
                                                      controller.entries.length,
                                                ),
                                              ],
                                            );
                                          },
                                    ),
                                    const SizedBox(height: 18),
                                    _GlassSection(
                                      padding: const EdgeInsets.fromLTRB(
                                        18,
                                        18,
                                        18,
                                        16,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: <Widget>[
                                              const Text(
                                                'Timeline',
                                                style: TextStyle(
                                                  fontSize: 22,
                                                  fontWeight: FontWeight.w800,
                                                  letterSpacing: -0.4,
                                                ),
                                              ),
                                              Text(
                                                '${controller.entries.length} / 7 saved',
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: Color(0xFF66727E),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 12),
                                          SizedBox(
                                            height: 240,
                                            child: controller.entries.isEmpty
                                                ? const _EmptyTimelineState()
                                                : ScrollConfiguration(
                                                    behavior:
                                                        const _NoGlowBehavior(),
                                                    child: ListView.separated(
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      itemCount: controller
                                                          .entries
                                                          .length,
                                                      separatorBuilder:
                                                          (
                                                            BuildContext
                                                            context,
                                                            int index,
                                                          ) {
                                                            return const SizedBox(
                                                              width: 14,
                                                            );
                                                          },
                                                      itemBuilder:
                                                          (
                                                            BuildContext
                                                            context,
                                                            int index,
                                                          ) {
                                                            final MoodEntry
                                                            entry = controller
                                                                .entries[index];

                                                            return TimelineEntryCard(
                                                              entry: entry,
                                                              shouldAnimate:
                                                                  controller
                                                                      .animatedEntryId ==
                                                                  entry.id,
                                                              animationNonce:
                                                                  controller
                                                                      .animationNonce,
                                                              onTap: () =>
                                                                  controller
                                                                      .replayEntry(
                                                                        entry
                                                                            .id,
                                                                      ),
                                                            );
                                                          },
                                                    ),
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection({required this.controller});

  final MoodController controller;

  @override
  Widget build(BuildContext context) {
    return _GlassSection(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF182130).withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Mood journal',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      color: Color(0xFF5B6473),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Mood Tracker',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: Color(0xFF2A3340),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'A brighter way to track how you feel.',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.2,
                    height: 0.98,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Tap a mood to log it instantly. Your last seven moments stay on the timeline, and every past entry can replay a small animation on tap.',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.55,
                    color: Color(0xFF5D6977),
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: MoodType.values
                      .map(
                        (MoodType mood) => _MoodLogButton(
                          mood: mood,
                          onTap: () => controller.logMood(mood),
                        ),
                      )
                      .toList(growable: false),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoodPanel extends StatelessWidget {
  const _MoodPanel({required this.controller});

  final MoodController controller;

  @override
  Widget build(BuildContext context) {
    final MoodType currentMood = controller.entries.isEmpty
        ? MoodType.neutral
        : controller.entries.first.mood;

    return _GlassSection(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Pick a mood',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: MoodType.values
                .map(
                  (MoodType mood) => _MoodLogButton(
                    mood: mood,
                    onTap: () => controller.logMood(mood),
                    expanded: true,
                  ),
                )
                .toList(growable: false),
          ),
          const SizedBox(height: 18),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 350),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(scale: animation, child: child),
              );
            },
            child: Container(
              key: ValueKey<MoodType>(currentMood),
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: <Color>[
                    currentMood.accentColor.withValues(alpha: 0.22),
                    Colors.white,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: currentMood.accentColor.withValues(alpha: 0.22),
                ),
              ),
              child: Row(
                children: <Widget>[
                  MoodFace(
                    mood: currentMood,
                    accentColor: currentMood.accentColor,
                    size: 104,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          currentMood.label,
                          style: TextStyle(
                            color: currentMood.accentColor,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.8,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          currentMood.subtitle,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.45,
                            color: Color(0xFF55606D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPanel extends StatelessWidget {
  const _StatusPanel({required this.latestMood, required this.entryCount});

  final MoodType latestMood;
  final int entryCount;

  @override
  Widget build(BuildContext context) {
    return _GlassSection(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Current pulse',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: <Color>[
                  latestMood.accentColor.withValues(alpha: 0.22),
                  Colors.white,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              border: Border.all(
                color: latestMood.accentColor.withValues(alpha: 0.2),
              ),
            ),
            child: Column(
              children: <Widget>[
                MoodFace(
                  mood: latestMood,
                  accentColor: latestMood.accentColor,
                  size: 98,
                ),
                const SizedBox(height: 12),
                Text(
                  latestMood.label,
                  style: TextStyle(
                    color: latestMood.accentColor,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Latest saved mood',
                  style: TextStyle(color: Color(0xFF66727E), fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _MetricTile(label: 'Entries stored', value: '$entryCount'),
          const SizedBox(height: 10),
          const _MetricTile(label: 'Timeline window', value: '7 latest moods'),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE0E6EF)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF687480),
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF182130),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackdropOrbs extends StatelessWidget {
  const _BackdropOrbs();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: <Widget>[
          Positioned(
            top: -90,
            left: -70,
            child: _Orb(color: const Color(0xFFFFD26B), size: 240),
          ),
          Positioned(
            top: 110,
            right: -55,
            child: _Orb(color: const Color(0xFF8DB4FF), size: 200),
          ),
          Positioned(
            bottom: -70,
            left: 80,
            child: _Orb(color: const Color(0xFFFFA8C2), size: 180),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: <Color>[
            color.withValues(alpha: 0.38),
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}

class _GlassSection extends StatelessWidget {
  const _GlassSection({required this.child, required this.padding});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withValues(alpha: 0.55)),
            gradient: LinearGradient(
              colors: <Color>[
                Colors.white.withValues(alpha: 0.76),
                Colors.white.withValues(alpha: 0.5),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: const Color(0xFFB6BDD5).withValues(alpha: 0.18),
                blurRadius: 36,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _NoGlowBehavior extends ScrollBehavior {
  const _NoGlowBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }

  @override
  Set<PointerDeviceKind> get dragDevices => <PointerDeviceKind>{
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
    PointerDeviceKind.unknown,
  };
}

class _MoodLogButton extends StatelessWidget {
  const _MoodLogButton({
    required this.mood,
    required this.onTap,
    this.expanded = false,
  });

  final MoodType mood;
  final VoidCallback onTap;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final Color accent = mood.accentColor;

    return SizedBox(
      width: expanded ? 175 : 160,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: accent.withValues(alpha: 0.26),
                width: 1.2,
              ),
              gradient: LinearGradient(
                colors: <Color>[
                  Colors.white.withValues(alpha: 0.86),
                  accent.withValues(alpha: 0.12),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: accent.withValues(alpha: 0.14),
                  blurRadius: 18,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  MoodFace(mood: mood, accentColor: accent, size: 42),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          mood.label,
                          style: TextStyle(
                            color: accent,
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          mood.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11,
                            height: 1.15,
                            color: Color(0xFF66727E),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.72),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFDFE6F0)),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: const Color(0xFFB6BDD5).withValues(alpha: 0.14),
                blurRadius: 26,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(Icons.timeline, size: 44, color: Color(0xFF7C8B99)),
              SizedBox(height: 10),
              Text(
                'No entries yet',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 6),
              Text(
                'Tap any mood chip above to create the first card in your timeline.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF617180),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
