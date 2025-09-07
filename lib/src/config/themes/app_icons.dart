part of 'themes.dart';

sealed class AppIcons {
  AppIcons._();

  static const String _fontFamily = 'AppIcons';

  static const IconData menu = IconData(0xe903, fontFamily: _fontFamily);
  static const IconData note = IconData(0xe902, fontFamily: _fontFamily);
  static const IconData favourite = IconData(0xe901, fontFamily: _fontFamily);
  static const IconData profile = IconData(0xe900, fontFamily: _fontFamily);
}
