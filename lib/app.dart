import 'package:flutter/material.dart';
import 'package:music_stats/src/features/pages/splash/splash_page.dart';

import 'src/features/components/keyboard/keyboard_dismiss.dart';
import 'src/routes/app_routes.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) => KeyboardDismiss(
        child: MaterialApp(
          navigatorKey: rootNavigatorKey,
          onGenerateRoute: AppRoutes.onGenerateRoute,
          home: const SplashPage(),
          title: 'Quality guest seating',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            splashFactory: NoSplash.splashFactory,
            pageTransitionsTheme: PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CustomPageTransitions(),
                TargetPlatform.iOS: CustomPageTransitions(),
              },
            ),
          ),
        ),
      );
}

class CustomPageTransitions extends PageTransitionsBuilder {
  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation,
          Animation<double> secondaryAnimation, Widget child) =>
      child;
}
