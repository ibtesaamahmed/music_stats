import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/routes/app_routes.dart';

class LinearBackground extends StatelessWidget {
  const LinearBackground({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Map<String, LinearGradient> moodGradients = {
      AppKeys.positive: const LinearGradient(
        colors: [
          Color(0xFF394199),
          Color(0xFF192036),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      AppKeys.sad: const LinearGradient(
        colors: [
          Color(0xFF870F00),
          Color(0xFF340009),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      AppKeys.neutral: const LinearGradient(
        colors: [
          Color(0xFF00643C),
          Color(0xFF010600),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    };
    return ValueListenableBuilder(
      valueListenable: localSource.prefs.listenable(
        keys: [
          AppKeys.maxMood,
        ],
      ),
      builder: (_, box, __) {
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: moodGradients[localSource.getMaxMood],
          ),
          child: SizedBox.expand(
            child: SafeArea(
              child: child,
            ),
          ),
        );
      },
    );
  }
}
