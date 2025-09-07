part of 'extensions.dart';

extension ContextExtension on BuildContext {
  double get screenHeight => MediaQuery.sizeOf(this).height;

  double get screenWidth => MediaQuery.sizeOf(this).width;

  Size get screenSize => MediaQuery.sizeOf(this);

  double h(final double height, [final bool isFlip = false]) =>
      MediaQuery.sizeOf(this).height * (height / (isFlip ? 800 : 360));

  double w(final double width, [final bool isFlip = false]) =>
      MediaQuery.sizeOf(this).width * (width / (isFlip ? 360 : 800));
}
