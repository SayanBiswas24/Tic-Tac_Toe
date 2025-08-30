import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  bool oTurn = true;
  List<String> displayXO = ['', '', '', '', '', '', '', '', ''];
  List<int> matchedIndexes = [];
  int attempts = 0;

  int oScore = 0;
  int xScore = 0;
  int filledBoxes = 0;
  String resultDeclaration = '';
  bool winnerFound = false;

  static var customWhiteFont = GoogleFonts.orbitron(
    textStyle: TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 28),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 52, 55, 56),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //SizedBox(height: 100),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        attempts == 0
                            ? Column(
                                children: [
                                  Text(
                                    'WELCOME TO TIC-TAC-TOE!!',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 35),
                                ],
                              )
                            : Container(
                                margin: EdgeInsets.only(
                                  left: 10,
                                  right: 10,
                                  bottom: 10,
                                  top: 35,
                                ),
                                padding: EdgeInsets.only(
                                  left: 3,
                                  right: 3,
                                  top: 5,
                                  bottom: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: oTurn
                                        ? Colors.yellow
                                        : Colors.transparent,
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      'Player O',
                                      style: GoogleFonts.orbitron(
                                        textStyle: TextStyle(
                                          color: oTurn
                                              ? Colors.yellowAccent
                                              : Colors.white,
                                          fontSize: 28,
                                          fontWeight: oTurn
                                              ? FontWeight.bold
                                              : FontWeight.normal,

                                          letterSpacing: 3,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      oScore.toString(),
                                      style: GoogleFonts.orbitron(
                                        textStyle: TextStyle(
                                          color: oTurn
                                              ? Colors.yellow
                                              : Colors.white,
                                          fontSize: 28,
                                          fontWeight: oTurn
                                              ? FontWeight.bold
                                              : FontWeight.normal,

                                          letterSpacing: 3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ],
                    ),

                    //const SizedBox(width: 20),
                    Container(
                      margin: EdgeInsets.only(
                        left: 10,
                        right: 10,
                        bottom: 10,
                        top: 35,
                      ),
                      padding: EdgeInsets.only(
                        left: 3,
                        right: 3,
                        top: 5,
                        bottom: 5,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: !oTurn ? Colors.yellow : Colors.transparent,
                          width: 3,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          attempts == 0
                              ? SizedBox()
                              : Column(
                                  children: [
                                    Text(
                                      'Player X',
                                      style: GoogleFonts.orbitron(
                                        textStyle: TextStyle(
                                          color: !oTurn
                                              ? Colors.yellowAccent
                                              : Colors.white,
                                          fontSize: 28,
                                          fontWeight: !oTurn
                                              ? FontWeight.bold
                                              : FontWeight.normal,

                                          letterSpacing: 3,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      xScore.toString(),
                                      style: GoogleFonts.orbitron(
                                        textStyle: TextStyle(
                                          color: !oTurn
                                              ? Colors.yellow
                                              : Colors.white,
                                          fontSize: 28,
                                          fontWeight: !oTurn
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          letterSpacing: 3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: AspectRatio(
                aspectRatio: 1,
                child: attempts == 0
                    ? Column(
                        children: [
                          SizedBox(height: 25),
                          Text(
                            'How to win the game :- \n\nA player wins if they place 3 of their marks in a row: \nHorizontally (―) \nVertically (|)\nDiagonally (╲ or ╱) \n \nThe first one with their turn is X.',
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                        ],
                      )
                    : GridView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: displayXO.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          return GestureDetector(
                            onTap: () => _tapped(index),
                            child: Container(
                              margin: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  width: 5,
                                  color: Colors.white,
                                ),
                                color: matchedIndexes.contains(index)
                                    ? Colors.amberAccent
                                    : Colors.blueGrey,
                              ),
                              child: Center(
                                child: Text(
                                  displayXO[index],
                                  style: GoogleFonts.coiny(
                                    textStyle: TextStyle(
                                      fontSize: 64,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(resultDeclaration, style: customWhiteFont),
                    SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.grey,
                        padding: EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                      onPressed: () {
                        _clearBoard();
                      },
                      child: Text(
                        attempts == 0 ? 'Start' : 'Play Again!',
                        style: TextStyle(fontSize: 20, color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _tapped(int index) {
    if (winnerFound || displayXO[index] != '') {
      return; //
    }

    setState(() {
      if (oTurn) {
        displayXO[index] = 'O';
      } else {
        displayXO[index] = 'X';
      }
      filledBoxes++;
      oTurn = !oTurn;
      _checkWinner();
    });
  }

  void _checkWinner() {
    //check 1st row
    if (displayXO[0] == displayXO[1] &&
        displayXO[0] == displayXO[2] &&
        displayXO[0] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[0]} Wins!!';
        matchedIndexes.addAll([0, 1, 2]);
        _updateScore(displayXO[0]);
      });
    }
    //check 2nd row
    if (displayXO[3] == displayXO[4] &&
        displayXO[3] == displayXO[5] &&
        displayXO[3] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[3]} Wins!!';
        matchedIndexes.addAll([3, 4, 5]);
        _updateScore(displayXO[3]);
      });
    }
    //check 3rd row
    if (displayXO[6] == displayXO[7] &&
        displayXO[6] == displayXO[8] &&
        displayXO[6] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[6]} Wins!!';
        matchedIndexes.addAll([6, 7, 8]);
        _updateScore(displayXO[6]);
      });
    }
    //check 1st column
    if (displayXO[0] == displayXO[3] &&
        displayXO[0] == displayXO[6] &&
        displayXO[0] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[0]} Wins!!';
        matchedIndexes.addAll([0, 3, 6]);
        _updateScore(displayXO[0]);
      });
    }
    //check 2nd column
    if (displayXO[1] == displayXO[4] &&
        displayXO[1] == displayXO[7] &&
        displayXO[1] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[1]} Wins!!';
        matchedIndexes.addAll([1, 4, 7]);
        _updateScore(displayXO[1]);
      });
    }
    //check 3rd column
    if (displayXO[2] == displayXO[5] &&
        displayXO[2] == displayXO[8] &&
        displayXO[2] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[2]} Wins!!';
        matchedIndexes.addAll([2, 5, 8]);
        _updateScore(displayXO[2]);
      });
    }
    //check 1st diagonal
    if (displayXO[0] == displayXO[4] &&
        displayXO[0] == displayXO[8] &&
        displayXO[0] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[0]} Wins!!';
        matchedIndexes.addAll([0, 4, 8]);
        _updateScore(displayXO[0]);
      });
    }
    //check 2nd diagonal
    if (displayXO[2] == displayXO[4] &&
        displayXO[2] == displayXO[6] &&
        displayXO[2] != '') {
      setState(() {
        resultDeclaration = 'Player ${displayXO[2]} Wins!!';
        matchedIndexes.addAll([2, 4, 6]);
        _updateScore(displayXO[2]);
      });
    } else if (!winnerFound && filledBoxes == 9) {
      setState(() {
        resultDeclaration = 'Game is a draw!';
      });
    }
  }

  void _updateScore(String winner) {
    if (winner == 'O') {
      oScore++;
    } else if (winner == 'X') {
      xScore++;
    }
    winnerFound = true;
  }

  void _clearBoard() {
    setState(() {
      for (int i = 0; i < displayXO.length; i++) {
        displayXO[i] = '';
      }
      resultDeclaration = '';
      matchedIndexes.clear();
      winnerFound = false;
      oTurn = true;
    });
    filledBoxes = 0;
    attempts++;
  }
}
