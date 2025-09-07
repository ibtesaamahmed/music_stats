import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/core/constants/app_keys.dart';
import 'package:music_stats/src/features/components/linear_background.dart';
import 'package:music_stats/src/features/components/linear_container.dart';
import 'package:music_stats/src/features/pages/main/main_page.dart';
import 'package:music_stats/src/routes/app_routes.dart';

part 'mixin/profile_mixin.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with ProfileMixin {
  double width = 0;

  @override
  Widget build(BuildContext context) {
    final subWidth = MediaQuery.sizeOf(context).width * 0.023;
    final Map<String, LinearGradient> moodActiveGradients = {
      AppKeys.positive: const LinearGradient(
        colors: [
          Color(0xFF4D9EDB),
          Color(0xFF222E72),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      AppKeys.sad: const LinearGradient(
        colors: [
          Color(0xFFD332A1),
          Color(0xFFF68C4B),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      AppKeys.neutral: const LinearGradient(
        colors: [
          Color(0xFFA5DB4D),
          Color(0xFF227255),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    };
    final Map<String, LinearGradient> moodInactiveGradients = {
      AppKeys.positive: const LinearGradient(
        colors: [
          Color(0xFF444AA0),
          Color(0xFF3F3A7F),
          Color(0xFF252B41),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      AppKeys.sad: const LinearGradient(
        colors: [
          Color(0xFFA04444),
          Color(0xFF7F3A3A),
          Color(0xFF412525),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      AppKeys.neutral: const LinearGradient(
        colors: [
          Color(0xFF44A074),
          Color(0xFF3A7F5A),
          Color(0xFF254132),
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
    };
    final Map<String, Color> moodInactiveColor = {
      AppKeys.positive: const Color(0xFF2C2C49),
      AppKeys.sad: const Color(0xFF492C2C),
      AppKeys.neutral: const Color(0xFF33492C),
    };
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
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        pageIndex.value = 2;
                      },
                      child: const Icon(
                        Icons.keyboard_arrow_left,
                        size: 48,
                        color: Color(0xB3FFFFFF) ?? Color(0xFFDCADAD),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        pageIndex.value = 0;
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
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 56 + 24, 24, 32),
              child: LinearContainer(
                child: ValueListenableBuilder(
                    valueListenable: localSource.prefs.listenable(
                      keys: [AppKeys.maxMood],
                    ),
                    builder: (_, box, __) {
                      return Column(
                        children: [
                          const Spacer(flex: 2),
                          const Text(
                            'AGE',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          ValueListenableBuilder(
                            valueListenable: ageValue,
                            builder: (_, value, ___) {
                              return StatefulBuilder(
                                builder: (context, setState) {
                                  if (width == 0) {
                                    Future.delayed(
                                      const Duration(milliseconds: 1),
                                      () {
                                        final result = context.findRenderObject() as RenderBox;
                                        width = result.size.width - 48;
                                        setState(() {});
                                      },
                                    );
                                  }
                                  return Stack(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            gradient: moodInactiveGradients[localSource.getMaxMood],
                                            borderRadius: BorderRadius.circular(50),
                                            boxShadow: const [
                                              BoxShadow(
                                                color: Color(0x8C000000),
                                                offset: Offset(0, 3),
                                                blurRadius: 2,
                                              )
                                            ],
                                          ),
                                          child: SizedBox(
                                            height: 4,
                                            width: width == 0 ? double.infinity : width,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(24),
                                        child: DecoratedBox(
                                          decoration: BoxDecoration(
                                            gradient: moodActiveGradients[localSource.getMaxMood],
                                          ),
                                          child: SizedBox(
                                            height: 4,
                                            width: width == 0 ? double.infinity : width * (value / 100),
                                          ),
                                        ),
                                      ),
                                      ColoredBox(
                                        color: Colors.blue.withOpacity(0),
                                        child: Slider(
                                          value: value,
                                          min: 0,
                                          max: 100,
                                          thumbColor: const Color(0xFFEBDAEF),
                                          activeColor: Colors.transparent,
                                          inactiveColor: Colors.transparent,
                                          onChanged: (value) {
                                            ageValue.value = value;
                                            localSource.setAge(value);
                                          },
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.only(
                                          left: value.toInt() < 10 ? 19 : 14,
                                          right: value.toInt() == 100 ? 11 : 16,
                                        ),
                                        child: Align(
                                          alignment: Alignment((2 * (value / 100) - 1), -1),
                                          child: Transform.translate(
                                            offset: const Offset(0, -10),
                                            child: Text(
                                              '${value.toInt()}',
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                          ),
                          const Spacer(flex: 2),
                          const Text(
                            'Creativity',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 0, right: 12),
                                  child: Listener(
                                    key: creativityKey,
                                    onPointerDown: (event) => _detectTapedItem(event, creativityKey, creativityValue),
                                    onPointerMove: (event) => _detectTapedItem(event, creativityKey, creativityValue),
                                    child: ValueListenableBuilder(
                                      valueListenable: creativityValue,
                                      builder: (_, creative, __) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            for (int i = 0; i <= 20; i++)
                                              Foo(
                                                index: i,
                                                child: i == 0
                                                    ? ColoredBox(
                                                        color: Colors.transparent,
                                                        child: SizedBox(
                                                          height: 40,
                                                          width: subWidth,
                                                        ),
                                                      )
                                                    : Container(
                                                        height: 40,
                                                        width: subWidth,
                                                        color: i <= creative
                                                            ? const Color(0xFF07FCAE)
                                                            : moodInactiveColor[localSource.getMaxMood],
                                                      ),
                                              ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Low',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'High',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            'Extraversion',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 0, right: 12),
                                  child: Listener(
                                    key: extraVersionKey,
                                    onPointerDown: (event) =>
                                        _detectTapedItem(event, extraVersionKey, extraVersionValue),
                                    onPointerMove: (event) =>
                                        _detectTapedItem(event, extraVersionKey, extraVersionValue),
                                    child: ValueListenableBuilder(
                                      valueListenable: extraVersionValue,
                                      builder: (_, extraVersion, __) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            for (int i = 0; i <= 20; i++)
                                              Foo(
                                                index: i,
                                                child: i == 0
                                                    ? ColoredBox(
                                                        color: Colors.transparent,
                                                        child: SizedBox(
                                                          height: 40,
                                                          width: subWidth,
                                                        ),
                                                      )
                                                    : Container(
                                                        height: 40,
                                                        width: subWidth,
                                                        color: i <= extraVersion
                                                            ? const Color(0xFF5371F3)
                                                            : moodInactiveColor[localSource.getMaxMood],
                                                      ),
                                              ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Low',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'High',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const Text(
                            'Empathy',
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                          const Spacer(),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 1, right: 12),
                                  child: Listener(
                                    key: empathyKey,
                                    onPointerDown: (event) => _detectTapedItem(event, empathyKey, empathyValue),
                                    onPointerMove: (event) => _detectTapedItem(event, empathyKey, empathyValue),
                                    child: ValueListenableBuilder(
                                      valueListenable: empathyValue,
                                      builder: (_, empathy, __) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            for (int i = 0; i <= 20; i++)
                                              Foo(
                                                index: i,
                                                child: i == 0
                                                    ? ColoredBox(
                                                        color: Colors.transparent,
                                                        child: SizedBox(
                                                          height: 40,
                                                          width: subWidth,
                                                        ),
                                                      )
                                                    : Container(
                                                        height: 40,
                                                        width: subWidth,
                                                        color: i <= empathy
                                                            ? const Color(0xFFAD3BDB)
                                                            : moodInactiveColor[localSource.getMaxMood],
                                                      ),
                                              ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Low',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      'High',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          const Spacer(flex: 3),
                        ],
                      );
                    }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Foo extends SingleChildRenderObjectWidget {
  const Foo({required Widget super.child, required this.index, super.key});

  final int index;

  @override
  FooBox createRenderObject(BuildContext context) => FooBox(index);

  @override
  void updateRenderObject(BuildContext context, FooBox renderObject) {
    renderObject.index = index;
  }
}

class FooBox extends RenderProxyBox {
  FooBox(this.index);

  int index;
}
