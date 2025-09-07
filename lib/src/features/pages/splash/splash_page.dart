import 'package:flutter/material.dart';
import 'package:music_stats/src/features/components/linear_background.dart';
import 'package:music_stats/src/routes/app_routes.dart';
import 'package:music_stats/src/routes/name_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    awaiting();
  }

  Future<void> awaiting() async {
    final result = await isInit.future;
    if (result) {
      Navigator.pushReplacementNamed(context, Routes.main);
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width * 0.75;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.2),
              child: Image(
                image: const AssetImage('assets/logo/default.png'),
                width: width,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
