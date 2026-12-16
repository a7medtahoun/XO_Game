import 'package:flutter/material.dart';

class HeadlineWidget extends StatelessWidget {
  const HeadlineWidget({
    super.key,
    required this.title,
    required this.font,
    required this.fontsize,
  });
  final String title;
  final String font;
  final double fontsize;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: fontsize,
        fontFamily: font,
        color: Colors.white,
      ),
    );
  }
}
