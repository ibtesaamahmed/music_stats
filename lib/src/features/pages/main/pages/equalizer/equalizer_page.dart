import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/features/components/linear_background.dart';
import 'package:music_stats/src/routes/app_routes.dart';

class EqualizerPage extends StatefulWidget {
  const EqualizerPage({super.key});

  @override
  State<EqualizerPage> createState() => _EqualizerPageState();
}

class _EqualizerPageState extends State<EqualizerPage> {
  final List<(int, int)> equalizer = [
    (10, 16),
    (16, 19),
    (3, 13),
    (1, 9),
    (15, 16),
    (18, 19),
    (10, 13),
  ];

  bool isFirst = true;

  @override
  Widget build(BuildContext context) {
    final Map<String, LinearGradient> moodActiveGradients = {
      AppKeys.positive: const LinearGradient(
        colors: [
          Color(0xFF4DA1DD),
          Color(0xFF4C54AE),
        ],
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
      ),
      AppKeys.sad: const LinearGradient(
        colors: [
          Color(0xFFEF795C),
          Color(0xFF702D2D),
        ],
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
      ),
      AppKeys.neutral: const LinearGradient(
        colors: [
          Color(0xFFAFC582),
          Color(0xFF519C54),
        ],
        begin: Alignment.bottomLeft,
        end: Alignment.topRight,
      ),
    };
    final Map<String, Color> moodActiveColor = {
      AppKeys.positive: const Color(0xFF5371F3),
      AppKeys.sad: const Color(0xFFE38C39),
      AppKeys.neutral: const Color(0xFF53F3A6),
    };
    final Map<String, Color> moodInactiveColor = {
      AppKeys.positive: const Color(0xFF2C2C49),
      AppKeys.sad: const Color(0xFF492C2C),
      AppKeys.neutral: const Color(0xFF34492C),
    };
    return Scaffold(
      body: LinearBackground(
        child: ValueListenableBuilder(
            valueListenable: localSource.prefs.listenable(
              keys: [AppKeys.maxMood],
            ),
            builder: (_, box, __) {
              return Stack(
                children: [
                  if (isFirst)
                    Positioned(
                      top: MediaQuery.sizeOf(context).height * 0.19,
                      left: 0,
                      child: SvgPicture.asset('assets/svg/equalizer_top_${localSource.getMaxMood}.svg'),
                    ),
                  if (isFirst)
                    Positioned(
                      right: 0,
                      bottom: -(MediaQuery.sizeOf(context).height * 0.04),
                      child: SvgPicture.asset('assets/svg/equalizer_bottom_${localSource.getMaxMood}.svg'),
                    ),
                  if (!isFirst)
                    Center(
                      child: SvgPicture.asset('assets/svg/equalizer_center_${localSource.getMaxMood}.svg'),
                    ),

                  ///
                  if (isFirst)
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: moodActiveGradients[localSource.getMaxMood],
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x73000000),
                              offset: Offset(0, 10),
                              blurRadius: 12,
                              spreadRadius: 0,
                            )
                          ],
                        ),
                        child: SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.35,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 36),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                for (int x = 0; x < 7; x++) ...[
                                  Flexible(
                                    child: SizedBox(
                                      height: (MediaQuery.sizeOf(context).height * 0.35) - (48 + 16),
                                      child: Column(
                                        children: [
                                          for (int y = 18; y >= 0; y--) ...[
                                            Flexible(
                                              child: equalizer[x].$2 <= y
                                                  ? const SizedBox.expand()
                                                  : ColoredBox(
                                                      color: equalizer[x].$1 <= y
                                                          ? moodInactiveColor[localSource.getMaxMood] ??
                                                              const Color(0xFF492C2C)
                                                          : moodActiveColor[localSource.getMaxMood] ??
                                                              const Color(0xFFE38C39),
                                                      child: const SizedBox.expand(),
                                                    ),
                                            ),
                                            if (y != 0) const SizedBox(height: 4),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (x != 6) const SizedBox(width: 3.5),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    left: 6,
                    right: 6,
                    child: SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          if (!isFirst)
                            GestureDetector(
                              onTap: () {
                                isFirst = true;
                                setState(() {});
                              },
                              child: const Icon(
                                Icons.keyboard_arrow_left,
                                size: 48,
                                color: Color(0xB3FFFFFF) ?? Color(0xFFDCADAD),
                              ),
                            ),
                          const Spacer(),
                          if (isFirst)
                            GestureDetector(
                              onTap: () {
                                isFirst = false;
                                setState(() {});
                              },
                              child: const Icon(
                                Icons.keyboard_arrow_right,
                                size: 48,
                                color: Color(0xB3FFFFFF) ?? Color(0xFFDCADAD),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),
      ),
    );
  }
}
