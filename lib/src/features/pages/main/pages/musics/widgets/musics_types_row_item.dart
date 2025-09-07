import 'package:flutter/material.dart';
import 'package:music_stats/src/features/pages/main/pages/musics/widgets/musics_item.dart';

class MusicsTypesRowItem extends StatelessWidget {
  const MusicsTypesRowItem({
    super.key,
    required this.count,
    required this.gradient,
    required this.text,
    this.isExpanded = true,
    required this.onDivorce,
    required this.onAdd,
  });

  final int count;
  final LinearGradient gradient;
  final String text;
  final bool isExpanded;
  final Function() onDivorce;
  final Function() onAdd;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        children: [
          isExpanded
              ? Expanded(
                  child: MusicsItemWidget(
                    count: count,
                    gradient: gradient,
                    onAdd: onAdd,
                    onDivorce: onDivorce,
                  ),
                )
              : MusicsItemWidget(
                  count: count,
                  gradient: gradient,
                  onAdd: onAdd,
                  onDivorce: onDivorce,
                ),
          SizedBox(
            height: 24,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
