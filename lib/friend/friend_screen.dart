
import 'package:flutter/material.dart';
import 'package:xogame/core/widgets/headline_widget.dart';
import 'package:xogame/friend/widgets/score_widget.dart';

class FriendScreen extends StatefulWidget {
  const FriendScreen({super.key});

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {
  List<String> sq = ["", "", "", "", "", "", "", "", ""];
  String first = "X";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff102121),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: .spaceAround,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                          size: 25,
                        ),
                      ),
                      HeadlineWidget(
                        title: "Vs Friend",
                        font: "first",
                        fontsize: 30,
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.restart_alt_outlined,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ScoreWidget(player: 'X', score: '1'),
                      Container(
                        width: 100,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            "Draw : 1",
                            style: TextStyle(
                              fontSize: 10,
                              fontFamily: "second",
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      ScoreWidget(player: 'O', score: '0'),
                    ],
                  ),
                  SizedBox(height: 20),
                  HeadlineWidget(
                    title: "Now is Time For X",
                    font: "second",
                    fontsize: 15,
                  ),
                  SizedBox(height: 20),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 0,
                      ),
                      itemCount: sq.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (sq[index] == "") {
                                if (first == "X") {
                                  sq[index] = "X";
                                  first = "O";
                                } else {
                                  sq[index] = "O";
                                  first = "X";
                                }
                              }
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.black, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                sq[index],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontFamily: "first",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
