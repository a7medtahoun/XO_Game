import 'package:flutter/material.dart';

class ScoreWidget extends StatefulWidget {
  const ScoreWidget({super.key, required this.player, required this.score});
  final String player;
  final int score;
  @override
  State<ScoreWidget> createState() => _ScoreWidgetState();
}

class _ScoreWidgetState extends State<ScoreWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 160,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          Text(
            widget.player,
            style: TextStyle(
              fontSize: 30,
              fontFamily: "first",
              fontWeight: FontWeight.bold,
              color: Color(0xff102121),
            ),
          ),
          Text(
            "score",
            style: TextStyle(
              fontSize: 20,
              fontFamily: "first",
              fontWeight: FontWeight.bold,
              color: Color(0xff102121),
            ),
          ),
          Text(
            "${widget.score}",
            style: TextStyle(
              fontSize: 24,
              fontFamily: "second",
              fontWeight: FontWeight.bold,
              color: Color(0xff102121),
            ),
          ),
        ],
      ),
    );
  }
}
