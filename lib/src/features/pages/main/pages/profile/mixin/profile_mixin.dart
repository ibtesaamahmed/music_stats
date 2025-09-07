part of 'package:music_stats/src/features/pages/main/pages/profile/profile_page.dart';

mixin ProfileMixin on State<ProfilePage> {
  final GlobalKey creativityKey = GlobalKey();
  final GlobalKey extraVersionKey = GlobalKey();
  final GlobalKey empathyKey = GlobalKey();
  late final ValueNotifier<double> ageValue;
  late final ValueNotifier<int> creativityValue;
  late final ValueNotifier<int> extraVersionValue;
  late final ValueNotifier<int> empathyValue;

  @override
  void initState() {
    super.initState();
    ageValue = ValueNotifier(localSource.getAge);
    creativityValue = ValueNotifier(localSource.getCreativity)
      ..addListener(() {
        localSource.setCreativity(creativityValue.value);
      });
    extraVersionValue = ValueNotifier(localSource.getExtraVersion)
      ..addListener(() {
        localSource.setExtraVersion(extraVersionValue.value);
      });
    empathyValue = ValueNotifier(localSource.getEmpathy)
      ..addListener(() {
        localSource.setEmpathy(empathyValue.value);
      });
  }

  void _detectTapedItem(final PointerEvent event, final GlobalKey key, final ValueNotifier<int> value) {
    final RenderBox box = key.currentContext!.findAncestorRenderObjectOfType<RenderBox>()!;
    final result = BoxHitTestResult();
    final Offset local = box.globalToLocal(event.position);
    if (box.hitTest(result, position: local)) {
      for (final hit in result.path) {
        final target = hit.target;
        if (target is FooBox) {
          value.value = target.index;
        }
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    creativityValue.removeListener(() {});
    extraVersionValue.removeListener(() {});
    empathyValue.removeListener(() {});
  }
}
