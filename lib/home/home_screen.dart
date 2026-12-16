
import 'package:flutter/material.dart';
import 'package:xogame/computer/computer_screen.dart';
import 'package:xogame/core/widgets/headline_widget.dart';
import 'package:xogame/friend/friend_screen.dart';
import 'package:xogame/home/widget/button_custom_widget.dart';
import 'package:xogame/home/widget/icon_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff102121),
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .center,
              children: [
                SizedBox(height: 50),
                HeadlineWidget(title:  "XOGAME",font: "first", fontsize: 50,),
                SizedBox(height: 15),
                 HeadlineWidget(title:  "TIC TAC TOE",font: "second", fontsize: 15,),
                SizedBox(height: 40),
                IconWidget(),
                SizedBox(height: 40,),
                ButtonCustomWidget(title: "Play Vs Friend", ontap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>FriendScreen()));
                }),
                SizedBox(height: 15,),
                ButtonCustomWidget(title: "Play Vs computer", ontap: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>ComputerScreen()));
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
