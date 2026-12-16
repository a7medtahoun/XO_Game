import 'package:flutter/material.dart';

class IconWidget extends StatelessWidget {
  const IconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 125,
                  backgroundImage: AssetImage("assets/images/xo.png"),
                );
  }
}