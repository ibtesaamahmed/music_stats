import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/config/themes/themes.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/features/pages/main/pages/equalizer/equalizer_page.dart';
import 'package:music_stats/src/features/pages/main/pages/home/home_page.dart';
import 'package:music_stats/src/features/pages/main/pages/musics/musics_page.dart';
import 'package:music_stats/src/features/pages/main/pages/profile/profile_page.dart';
import 'package:music_stats/src/routes/app_routes.dart';

ValueNotifier<int> pageIndex = ValueNotifier(0);

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final Map<String, Color> moodColors = {
    AppKeys.positive: const Color(0xFF202750),
    AppKeys.sad: const Color(0xFFD08B41),
    AppKeys.neutral: const Color(0xFF00492A),
  };
  final Map<String, Color> moodButtonColors = {
    AppKeys.positive: const Color(0xFF39429B),
    AppKeys.sad: const Color(0xFF653400),
    AppKeys.neutral: const Color(0xFF59AC75),
  };
  final Map<String, Color> moodActiveColors = {
    AppKeys.positive: const Color(0xFF9C98D4),
    AppKeys.sad: const Color(0xFFFFC07C),
    AppKeys.neutral: const Color(0xFF95F985),
  };

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
        valueListenable: pageIndex,
        builder: (_, index, __) {
          return Scaffold(
            body: IndexedStack(
              index: pageIndex.value,
              children: const [
                HomePage(),
                MusicsPage(),
                EqualizerPage(),
                ProfilePage(),
              ],
            ),
            bottomNavigationBar: ValueListenableBuilder(
                valueListenable: localSource.prefs.listenable(
                  keys: [
                    AppKeys.maxMood,
                  ],
                ),
                builder: (_, box, __) {
                  return BottomNavigationBar(
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: moodColors[localSource.getMaxMood],
                    selectedItemColor: moodActiveColors[localSource.getMaxMood],
                    unselectedItemColor: moodButtonColors[localSource.getMaxMood],
                    showSelectedLabels: false,
                    showUnselectedLabels: false,
                    currentIndex: pageIndex.value,
                    onTap: (index) {
                      pageIndex.value = index;
                    },
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(
                          AppIcons.menu,
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(
                          AppIcons.note,
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(
                          AppIcons.favourite,
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(
                          AppIcons.profile,
                        ),
                        label: '',
                      ),
                    ],
                  );
                }),
          );
        });
  }
}
