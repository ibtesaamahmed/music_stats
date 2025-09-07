import 'package:flutter/material.dart';
import 'package:music_stats/src/features/pages/main/pages/musics/widgets/musics_types_row_item.dart';

class MusicsRow extends StatelessWidget {
  const MusicsRow({
    super.key,
    required this.width,
    required this.title,
    required this.last,
    required this.list,
    this.isExpanded = true,
  });

  final double width;
  final String title;
  final String last;
  final List<(int, LinearGradient, String, VoidCallback, VoidCallback)> list;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: isExpanded
              ? width == 0
                  ? 0
                  : ((width - 24) / 3) + 24
              : null,
          child: Row(
            children: [
              for (final data in list) ...[
                MusicsTypesRowItem(
                  count: data.$1,
                  gradient: data.$2,
                  text: data.$3,
                  onDivorce: data.$4,
                  onAdd: data.$5,
                  isExpanded: isExpanded,
                ),
                if (data.$3 != last) const SizedBox(width: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
