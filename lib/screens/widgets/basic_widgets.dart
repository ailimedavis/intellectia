import 'package:flutter/material.dart';

class VerticalPadding extends StatelessWidget {
  final double height;
  const VerticalPadding({super.key, this.height = 16});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}
