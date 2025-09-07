import 'package:flutter/material.dart';

class MusicsItemWidget extends StatelessWidget {
  const MusicsItemWidget({
    super.key,
    required this.count,
    required this.gradient,
    required this.onDivorce,
    required this.onAdd,
  });

  final int count;
  final LinearGradient gradient;
  final Function() onDivorce;
  final Function() onAdd;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: gradient,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onDivorce,
            child: const Icon(
              Icons.remove,
              color: Colors.white,
            ),
          ),
          Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white,
            ),
          ),
          GestureDetector(
            onTap: onAdd,
            child: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
