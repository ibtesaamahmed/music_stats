import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:music_stats/src/data/local/local_source.dart';
import 'package:music_stats/src/features/pages/main/main_page.dart';
import 'package:music_stats/src/routes/name_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
late final Box<dynamic> box;
late final LocalSource localSource;
final Completer<bool> isInit = Completer();

sealed class AppRoutes {
  AppRoutes._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    if (kDebugMode) {
      print('route : ${settings.name}');
    }
    switch (settings.name) {
      case Routes.main:
        return MaterialPageRoute(
          settings: const RouteSettings(name: Routes.main),
          builder: (_) => const MainPage(),
        );
      // case Routes.projects:
      //   return MaterialPageRoute(builder: (_) => const ProjectsPage());
      // case Routes.lobbyLayout:
      //   return MaterialPageRoute(
      //     builder: (_) => const LobbyLayoutPage(),
      //   );
      // case Routes.lobbyLayout2:
      //   return MaterialPageRoute(
      //     builder: (_) => LobbyLayout2Page(
      //       project: settings.arguments as ProjectModel,
      //     ),
      //   );
      // case Routes.viewProject:
      //   return MaterialPageRoute(
      //     builder: (_) => ViewProjectPage(
      //       project: settings.arguments as ProjectModel,
      //     ),
      //   );
      default:
        return MaterialPageRoute(builder: (_) => const Scaffold());
    }
  }
}
