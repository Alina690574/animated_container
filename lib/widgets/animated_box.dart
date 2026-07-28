import 'package:flutter/material.dart';

class AnimatedBox extends StatelessWidget {
  final int index;

  const AnimatedBox({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {

    List<Color> colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
    ];

    List<double> sizes = [
      100,
      150,
      200,
      250,
    ];

    return AnimatedContainer(
      duration: const Duration(seconds: 1),

      width: sizes[index],
      height: sizes[index],

      decoration: BoxDecoration(
        color: colors[index],
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}