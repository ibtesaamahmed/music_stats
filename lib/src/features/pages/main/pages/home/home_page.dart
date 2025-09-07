import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/features/components/linear_background.dart';
import 'package:music_stats/src/features/components/linear_container.dart';
import 'package:music_stats/src/routes/app_routes.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: localSource.prefs.listenable(
          keys: [
            AppKeys.maxMood,
          ],
        ),
        builder: (_, box, __) {
          return LinearBackground(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 56 + 24, 24, 32),
              child: LinearContainer(
                child: Stack(
                  children: [
                    Center(
                      child: SvgPicture.asset('assets/svg/home_main_icon_${localSource.getMaxMood}.svg'),
                    ),
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: SvgPicture.asset('assets/svg/home_icon_${localSource.getMaxMood}.svg'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
