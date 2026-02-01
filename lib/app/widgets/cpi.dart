import 'package:flutter/material.dart';

class CPI extends StatelessWidget {
  CPI({super.key, this.strokeWidth = 3, this.color});
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        color: color,
        strokeWidth: strokeWidth,
      ),
    );
  }
}
