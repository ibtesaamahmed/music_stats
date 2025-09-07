import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/routes/app_routes.dart';

class LinearContainer extends StatelessWidget {
  const LinearContainer({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final Map<String, Color> moodColors = {
      AppKeys.positive: const Color(0xFF202750),
      AppKeys.sad: const Color(0xFF3C0E00),
      AppKeys.neutral: const Color(0xFF042808),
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
            color: moodColors[localSource.getMaxMood]!,
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [
              BoxShadow(
                color: Color(0x73000000),
                offset: Offset(0, 6),
                blurRadius: 6,
                spreadRadius: 0,
              )
            ],
          ),
          child: SizedBox.expand(
            child: child,
          ),
        );
      },
    );
  }
}
