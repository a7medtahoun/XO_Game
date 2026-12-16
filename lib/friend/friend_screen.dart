import 'dart:async';

import 'package:flutter/material.dart';
import 'package:xogame/core/widgets/headline_widget.dart';
import 'package:xogame/friend/widgets/score_widget.dart';
import 'package:xogame/home/home_screen.dart';

class FriendScreen extends StatefulWidget {
  const FriendScreen({super.key});

  @override
  State<FriendScreen> createState() => _FriendScreenState();
}

class _FriendScreenState extends State<FriendScreen> {
  List<String> sq = ["", "", "", "", "", "", "", "", ""];
  String first = "X";
  String winnerPlayer = "";
  int xScore = 0;
  int oScore = 0;
  int drawScore = 0;
  bool isplay = true, isWin = false;
  String getWinner() {
    List<List<int>> winindex = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];
    for (int i = 0; i < winindex.length; i++) {
      String a = sq[winindex[i][0]];
      String b = sq[winindex[i][1]];
      String c = sq[winindex[i][2]];
      if (a == b && b == c && a != "") {
        return a;
      }
      if (!sq.contains("")) {
        return "Draw";
      }
    }
    return "";
  }

  void clearBoard() {
    for (int i = 0; i < sq.length; i++) {
      setState(() {
        sq[i] = "";
      });
    }
  }

  Timer? timer;
  void startTimer() {
    setState(() {
      isplay = false;
      isWin = true;
    });
    timer = Timer.periodic(Duration(seconds: 3), (timer) {
      clearBoard();
      setState(() {
        isplay = true;
        isWin = false;
      });
      timer.cancel();
    });
  }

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
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: .center,
                    children: [
                      SizedBox(height: 25),
                      Row(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                                (route) => false,
                              );
                            },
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
                            onPressed: () {
                              setState(() {
                                xScore = 0;
                                oScore = 0;
                                drawScore = 0;
                                clearBoard();
                              });
                            },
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
                          ScoreWidget(player: 'X', score: xScore),
                          Container(
                            width: 100,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                "Draw:$drawScore",
                                style: TextStyle(
                                  fontSize: 10,
                                  fontFamily: "second",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          ScoreWidget(player: 'O', score: oScore),
                        ],
                      ),
                      SizedBox(height: 20),
                      HeadlineWidget(
                        title: "Now is Time For $first",
                        font: "second",
                        fontsize: 15,
                      ),
                      SizedBox(height: 20),
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 0,
                                mainAxisSpacing: 0,
                              ),
                          itemCount: sq.length,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (sq[index] == "" && isplay) {
                                    if (first == "X") {
                                      sq[index] = "X";
                                      winnerPlayer = getWinner();
                                      if (winnerPlayer == "X") {
                                        xScore++;
                                        first = "X";
                                        startTimer();
                                      } else if (winnerPlayer == "O") {
                                        oScore++;
                                        first = "O";
                                        startTimer();
                                      } else if (winnerPlayer == "Draw") {
                                        drawScore++;
                                        startTimer();
                                      } else {
                                        first = "O";
                                      }
                                    } else {
                                      sq[index] = "O";
                                      winnerPlayer = getWinner();
                                      if (winnerPlayer == "X") {
                                        xScore++;
                                        first = "X";
                                        startTimer();
                                      } else if (winnerPlayer == "O") {
                                        oScore++;
                                        first = "O";
                                        startTimer();
                                      } else if (winnerPlayer == "Draw") {
                                        drawScore++;
                                        startTimer();
                                      } else {
                                        first = "X";
                                      }
                                      first = "X";
                                    }
                                  }
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 2,
                                  ),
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
                  if (isWin)
                    Center(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: 120,
                        child: Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              "$winnerPlayer is Win",
                              style: TextStyle(
                                fontSize: 24,
                                color: Color.fromRGBO(1, 41, 41, 1),
                                fontFamily: "first",
                              ),
                            ),
                          ),
                        ),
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
