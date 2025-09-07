import 'dart:math';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio/just_audio.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/core/constants/gradients.dart';
import 'package:music_stats/src/core/extensions/extensions.dart';
import 'package:music_stats/src/features/components/linear_background.dart';
import 'package:music_stats/src/features/components/linear_container.dart';
import 'package:music_stats/src/features/pages/main/pages/musics/widgets/musics_row.dart';
import 'package:music_stats/src/routes/app_routes.dart';

part 'mixin/musics_mixin.dart';

class MusicsPage extends StatefulWidget {
  const MusicsPage({super.key});

  @override
  State<MusicsPage> createState() => _MusicsPageState();
}

class _MusicsPageState extends State<MusicsPage> with MusicsMixin {
  PageController pageController = PageController();
  ValueNotifier<bool> isFirst = ValueNotifier(true);
  double width = 0;
  AudioPlayer audioPLayer = AudioPlayer();
  final Map<String, LinearGradient> moodCardGradients = {
    AppKeys.positive: const LinearGradient(
      colors: [
        Color(0xFF4DA0DC),
        Color(0xFF4C54AE),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.sad: const LinearGradient(
      colors: [
        Color(0xFFDFB22C),
        Color(0xFFEC474E),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.neutral: const LinearGradient(
      colors: [
        Color(0xFF66C452),
        Color(0xFF22782F),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  };
  final Map<String, LinearGradient> moodButtonGradients = {
    AppKeys.positive: const LinearGradient(
      colors: [
        Color(0xFF434DAE),
        Color(0xFF243288),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.sad: const LinearGradient(
      colors: [
        Color(0xFFCE30A6),
        Color(0xFFAF273D),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.neutral: const LinearGradient(
      colors: [
        Color(0xFF434DAE),
        Color(0xFF243288),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  };
  final Map<String, LinearGradient> moodMusicGradients = {
    AppKeys.positive: const LinearGradient(
      colors: [
        Color(0xFF444AA0),
        Color(0xFF3F3A7F),
        Color(0xFF252B41),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.sad: const LinearGradient(
      colors: [
        Color(0xFFA04444),
        Color(0xFF1A0404),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    AppKeys.neutral: const LinearGradient(
      colors: [
        Color(0xFF56A044),
        Color(0xFF1E3E25),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  };
  final ValueNotifier<int?> currentIndex = ValueNotifier(null);
  final ValueNotifier<bool> isPlaying = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    final List<(String, String)> sounds = [
      ('Rap God - Eminem', 'assets/sounds/Eminem - Rap God.mp3'),
      ('snowfall - øneheart x reidenshi', 'assets/sounds/snowfall.mp3'),
      ('Despacito - Luis Fonsi Ft. Daddy Yankee', 'assets/sounds/despacito.mp3'),
      ('Way down we go - KALEO', 'assets/sounds/way down we go.mp3'),
      ('Thunder - Imagine Dragons', 'assets/sounds/thunder.m4a'),
    ];
    audioPLayer.playerStateStream.listen((event) async {
      if(event.processingState == ProcessingState.completed) {
        final list = [0, 1, 2, 3, 4]..removeAt(currentIndex.value!);
        currentIndex.value = list[Random().nextInt(list.length)];
        await audioPLayer
            .setAudioSource(AudioSource.asset(sounds[currentIndex.value!].$2));
        audioPLayer.play();
        isPlaying.value = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<(String, String)> sounds = [
      ('Rap God - Eminem', 'assets/sounds/Eminem - Rap God.mp3'),
      ('snowfall - øneheart x reidenshi', 'assets/sounds/snowfall.mp3'),
      ('Despacito - Luis Fonsi Ft. Daddy Yankee', 'assets/sounds/despacito.mp3'),
      ('Way down we go - KALEO', 'assets/sounds/way down we go.mp3'),
      ('Thunder - Imagine Dragons', 'assets/sounds/thunder.m4a'),
    ];
    return Scaffold(
      body: LinearBackground(
        child: Stack(
          children: [
            Positioned(
              top: 8,
              left: 6,
              right: 6,
              child: SizedBox(
                width: double.infinity,
                child: ValueListenableBuilder(
                  valueListenable: isFirst,
                  builder: (_, isFirst, __) {
                    return Row(
                      children: [
                        if (!isFirst)
                          GestureDetector(
                            onTap: () {
                              this.isFirst.value = true;
                              pageController.animateToPage(
                                0,
                                duration: const Duration(milliseconds: 1),
                                curve: Curves.linear,
                              );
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
                              this.isFirst.value = false;
                              pageController.animateToPage(
                                1,
                                duration: const Duration(milliseconds: 1),
                                curve: Curves.linear,
                              );
                            },
                            child: const Icon(
                              Icons.keyboard_arrow_right,
                              size: 48,
                              color: Color(0xB3FFFFFF) ?? Color(0xFFDCADAD),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 56 + 24),
              child: PageView(
                controller: pageController,
                physics: const NeverScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                    child: LinearContainer(
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: StatefulBuilder(
                              builder: (context, subSetState) {
                                if (width == 0) {
                                  Future.delayed(
                                    const Duration(milliseconds: 1),
                                    () {
                                      final result = context.findRenderObject() as RenderBox;
                                      width = result.size.width;
                                      subSetState(() {});
                                    },
                                  );
                                }
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Spacer(flex: 2),
                                    Flexible(
                                      flex: 6,
                                      child: ValueListenableBuilder(
                                          valueListenable: localSource.prefs.listenable(
                                            keys: [AppKeys.maxMood],
                                          ),
                                          builder: (_, box, __) {
                                            return DecoratedBox(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(16),
                                                gradient:
                                                    moodCardGradients[localSource.getMaxMood] ?? Gradients.orangeAndRed,
                                              ),
                                              child: SizedBox.expand(
                                                child: Column(
                                                  children: [
                                                    const Spacer(),
                                                    const Text(
                                                      'Identify your mood',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                    const Spacer(),
                                                    Container(
                                                      height: 32,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(6),
                                                        gradient: moodButtonGradients[localSource.getMaxMood],
                                                      ),
                                                      padding: const EdgeInsets.all(0),
                                                      child: ElevatedButton(
                                                        onPressed: () {},
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor: Colors.transparent,
                                                          shadowColor: Colors.transparent,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius: BorderRadius.circular(6),
                                                          ),
                                                        ),
                                                        child: Text(
                                                          localSource.getMaxMood.getMoodName,
                                                          style: const TextStyle(
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(height: 12),
                                                  ],
                                                ),
                                              ),
                                            );
                                          }),
                                    ),
                                    const SizedBox(height: 24),
                                    ValueListenableBuilder(
                                        valueListenable: localSource.prefs.listenable(
                                          keys: [
                                            'Like',
                                            'Dislike',
                                            'Neutral',
                                          ],
                                        ),
                                        builder: (_, box, __) {
                                          return MusicsRow(
                                            width: width,
                                            title: 'Main Types',
                                            last: 'Neutral',
                                            list: [
                                              (
                                                localSource.getOthers('Like'),
                                                Gradients.lightGreenEndBlue,
                                                'Like',
                                                () => localSource.setOthers('Like', localSource.getOthers('Like') - 1),
                                                () => localSource.setOthers('Like', localSource.getOthers('Like') + 1),
                                              ),
                                              (
                                                localSource.getOthers('Dislike'),
                                                Gradients.pinkEndBlue,
                                                'Dislike',
                                                () => localSource.setOthers(
                                                    'Dislike', localSource.getOthers('Dislike') - 1),
                                                () => localSource.setOthers(
                                                    'Dislike', localSource.getOthers('Dislike') + 1),
                                              ),
                                              (
                                                localSource.getOthers('Neutral'),
                                                Gradients.orangeAndRed,
                                                'Neutral',
                                                () => localSource.setOthers(
                                                    'Neutral', localSource.getOthers('Neutral') - 1),
                                                () => localSource.setOthers(
                                                    'Neutral', localSource.getOthers('Neutral') + 1),
                                              ),
                                            ],
                                          );
                                        }),
                                    const Spacer(),
                                    ValueListenableBuilder(
                                        valueListenable: localSource.prefs.listenable(
                                          keys: [
                                            'Groups',
                                            'Solo',
                                            'Instrument',
                                          ],
                                        ),
                                        builder: (_, box, __) {
                                          return MusicsRow(
                                            width: width,
                                            title: 'Three Areas',
                                            last: 'Instrument',
                                            list: [
                                              (
                                                localSource.getOthers('Groups'),
                                                Gradients.lightBlueEndBlue,
                                                'Groups',
                                                () => localSource.setOthers(
                                                    'Groups', localSource.getOthers('Groups') - 1),
                                                () => localSource.setOthers(
                                                    'Groups', localSource.getOthers('Groups') + 1),
                                              ),
                                              (
                                                box.get('Solo') ?? 0,
                                                Gradients.pinkEndOrange,
                                                'Solo',
                                                () => localSource.setOthers('Solo', localSource.getOthers('Solo') - 1),
                                                () => localSource.setOthers('Solo', localSource.getOthers('Solo') + 1),
                                              ),
                                              (
                                                box.get('Instrument') ?? 0,
                                                Gradients.greenEndBlue,
                                                'Instrument',
                                                () => localSource.setOthers(
                                                    'Instrument', localSource.getOthers('Instrument') - 1),
                                                () => localSource.setOthers(
                                                    'Instrument', localSource.getOthers('Instrument') + 1),
                                              ),
                                            ],
                                          );
                                        }),
                                    const Spacer(),
                                    ValueListenableBuilder(
                                      valueListenable: localSource.prefs.listenable(
                                        keys: [
                                          AppKeys.positive,
                                          AppKeys.sad,
                                          AppKeys.neutral,
                                        ],
                                      ),
                                      builder: (_, box, __) {
                                        return MusicsRow(
                                          width: width,
                                          title: 'Mood',
                                          last: 'Neutral',
                                          list: [
                                            (
                                              localSource.getMood(AppKeys.positive),
                                              Gradients.orangeAndRed,
                                              'Positive',
                                              () => localSource.setMood(
                                                  AppKeys.positive, localSource.getMood(AppKeys.positive) - 1),
                                              () => localSource.setMood(
                                                  AppKeys.positive, localSource.getMood(AppKeys.positive) + 1),
                                            ),
                                            (
                                              localSource.getMood(AppKeys.sad),
                                              Gradients.lightGreenEndBlue,
                                              'Sad',
                                              () => localSource.setMood(
                                                  AppKeys.sad, localSource.getMood(AppKeys.sad) - 1),
                                              () => localSource.setMood(
                                                  AppKeys.sad, localSource.getMood(AppKeys.sad) + 1),
                                            ),
                                            (
                                              localSource.getMood(AppKeys.neutral),
                                              Gradients.lightBlueEndBlue,
                                              'Neutral',
                                              () => localSource.setMood(
                                                  AppKeys.neutral, localSource.getMood(AppKeys.neutral) - 1),
                                              () => localSource.setMood(
                                                  AppKeys.neutral, localSource.getMood(AppKeys.neutral) + 1),
                                            ),
                                          ],
                                          isExpanded: false,
                                        );
                                      },
                                    ),
                                    const Spacer(flex: 2),
                                  ],
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                    child: LinearContainer(
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Material(
                              color: Colors.transparent,
                              child: Center(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: sounds.length,
                                  itemBuilder: (_, index) {
                                    final LinearGradient gradient = switch (index) {
                                      0 => Gradients.pinkEndOrange,
                                      1 => Gradients.lightGreenEndBlue,
                                      2 => Gradients.pinkEndBlue,
                                      3 => Gradients.greenEndBlue,
                                      4 => Gradients.orangeAndRed,
                                      int() => throw UnimplementedError(),
                                    };
                                    return InkWell(
                                      onTap: () async {
                                        if (currentIndex.value != index) {
                                          currentIndex.value = index;
                                          await audioPLayer.setAudioSource(AudioSource.asset(sounds[index].$2));
                                          audioPLayer.play();
                                          isPlaying.value = true;
                                        }
                                        // if (currentIndex.value == index) {
                                        //   if (audioPLayer.playing) {
                                        //     audioPLayer.pause();
                                        //     return;
                                        //   } else if (audioPLayer.duration != null) {
                                        //     audioPLayer.play();
                                        //     return;
                                        //   }
                                        // } else {
                                        //   currentIndex.value = index;
                                        //   await audioPLayer.setAudioSource(AudioSource.asset(sounds[index].$2));
                                        //   audioPLayer.play();
                                        // }
                                      },
                                      child: Ink(
                                        height: 64,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          gradient: moodMusicGradients[localSource.getMaxMood],
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Color(0x40000000),
                                              offset: Offset(0, 4),
                                              blurRadius: 4,
                                              spreadRadius: 0,
                                            )
                                          ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            const SizedBox(width: 16),
                                            Text(
                                              '0${index + 1}',
                                              style: const TextStyle(color: Colors.white),
                                            ),
                                            const SizedBox(width: 16),
                                            DecoratedBox(
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                gradient: gradient,
                                              ),
                                              child: const SizedBox.square(dimension: 48),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: SizedBox(
                                                height: 56,
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    const Text(
                                                      'Group',
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                    Text(
                                                      sounds[index].$1,
                                                      maxLines: 2,
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        color: Color(0xFF9871BD),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            AnimatedBuilder(
                                              animation: Listenable.merge([
                                                isPlaying,
                                                currentIndex,
                                              ]),
                                              // valueListenable: currentIndex,
                                              builder: (_, __) {
                                                return currentIndex.value == index
                                                    ? IconButton(
                                                        onPressed: () async {
                                                          if (currentIndex.value == index) {
                                                            if (audioPLayer.playing) {
                                                              audioPLayer.pause();
                                                              isPlaying.value = false;
                                                              return;
                                                            } else if (audioPLayer.duration != null) {
                                                              audioPLayer.play();
                                                              isPlaying.value = true;
                                                              return;
                                                            }
                                                          } else {
                                                            currentIndex.value = index;
                                                            await audioPLayer
                                                                .setAudioSource(AudioSource.asset(sounds[index].$2));
                                                            audioPLayer.play();
                                                            isPlaying.value = true;
                                                          }
                                                        },
                                                        icon: Icon(
                                                          isPlaying.value ? Icons.pause : Icons.play_arrow,
                                                          color: Colors.white,
                                                        ),
                                                      )
                                                    : const SizedBox(width: 24);
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                  separatorBuilder: (_, index) {
                                    return const SizedBox(height: 16);
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
