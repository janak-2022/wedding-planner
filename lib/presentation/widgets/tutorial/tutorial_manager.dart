import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/index.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class TutorialData {
  final String id;
  final GlobalKey key;
  final String title;
  final String description;

  TutorialData({
    required this.id,
    required this.key,
    required this.title,
    required this.description,
  });

  TargetFocus toTarget(BuildContext context) {
    return TargetFocus(
      identify: id,
      keyTarget: key,
      color: Colors.black,
      shape: ShapeLightFocus.RRect,
      contents: [
        TargetContent(
          align: ContentAlign.bottom,
          builder: (ctx, controller) {
            return TutorialContentWidget(
              title: title,
              description: description,
            );
          },
        ),
      ],
    );
  }
}

class TutorialManager {
  static final TutorialManager _instance = TutorialManager._internal();

  factory TutorialManager() => _instance;

  TutorialManager._internal();

  final Map<String, List<TutorialData>> _tutorials = {};

  void registerTutorial(String tutorialId, List<TutorialData> steps) {
    _tutorials[tutorialId] = steps;
  }

  void startTutorial(String tutorialId, BuildContext context) {
    final steps = _tutorials[tutorialId];
    if (steps == null || steps.isEmpty) {
      return;
    }

    final targets = steps.map((e) => e.toTarget(context)).toList();

    TutorialCoachMark(
      targets: targets,
      hideSkip: true,
      paddingFocus: 30,
      opacityShadow: 0.8,
      pulseEnable: false,
      colorShadow: Colors.black.withOpacity(0.6),
      onFinish: () {
        completeTutorial(tutorialId);
      },
      onClickTarget: (target) {

      },
    ).show(context: context);
  }

  void completeTutorial(String tutorialId) {
    debugPrint('Completing tutorial: $tutorialId');
  }
}
