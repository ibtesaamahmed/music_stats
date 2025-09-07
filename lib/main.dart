import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive/hive.dart';
import 'package:music_stats/src/data/local/local_source.dart';
import 'package:path_provider/path_provider.dart';

import 'app.dart';
import 'src/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initHive();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then(
    (_) => runApp(const MainApp()),
  );
}

Future<void> initHive() async {
  const boxName = 'local_source';
  final Directory directory = await getApplicationDocumentsDirectory();
  Hive.init(directory.path);
  box = await Hive.openBox<dynamic>(boxName);
  localSource = LocalSource(box);
  isInit.complete(true);
  // soundSetting = SoundService.instance;
}

