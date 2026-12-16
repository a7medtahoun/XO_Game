# XO Game

A Tic Tac Toe mobile game built with **Flutter**. Two players take turns on the same device, with a live scoreboard that tracks wins for X, wins for O, and draws.

This project was built as a hands-on task during my **Flutter training at the National Telecommunication Institute (NTI)**, under the Ministry of Communications and Information Technology, Egypt, with instructor **Youssef Hadwa**.

## App Walkthrough

### 1. Splash Screen
![Splash screen](screenshots/splash.png)

The first screen when the app opens. It shows the game logo (a retro handheld console) with the **XOGAME** title on a dark background, then moves to the home screen.

### 2. Home Screen
![Home screen](screenshots/home.png)

The main menu. It has the **XOGAME** title, the "Tic Tac Toe" subtitle, a hand-drawn board illustration, and the **Play Vs Friend** button that starts a local two-player match.

### 3. New Round
![New round](screenshots/game_start.png)

The game screen at the start of a round. The top bar has a back button, the "Vs Friend" title, and a restart button. Under it, the scoreboard shows **X score**, **O score**, and the **Draw** counter, all at zero. The line "Now is Time For X" shows whose turn it is, and the 3x3 board is empty.

### 4. Playing a Round
![Playing a round](screenshots/game_move.png)

After X taps a cell, the mark appears on the board and the turn indicator switches to **O**. Taps on a cell that is already taken are ignored.

### 5. X Wins
![X wins](screenshots/x_win.png)

When X completes a line, a result banner shows **"X is win"** and the **X score** goes up by one.

### 6. Draw
![Draw](screenshots/draw.png)

When the board is full and nobody has a line, the banner announces the draw and the **Draw** counter goes up by one.

### 7. O Wins
![O wins](screenshots/o_win.png)

When O completes a line, the banner shows **"O is win"** and the **O score** goes up by one. The scores stay on screen across rounds.

## Features

- Animated splash screen with the game logo
- Play against a friend on the same device
- Turn indicator that shows whose move it is
- Automatic win and draw detection after every move
- Result banner when a round ends
- Scoreboard for X wins, O wins, and draws
- Restart button to start a fresh round
- Back button to return to the home screen
- Custom pixel-style fonts and a dark theme

## Built With

- [Flutter](https://flutter.dev)
- Dart
- Material widgets and custom fonts

## How It Works

The board is stored as a list of 9 cells. After every move the game checks 8 winning combinations (3 rows, 3 columns, 2 diagonals). If one player owns all three cells of a combination, that player wins the round. If the board fills up with no winner, the round is a draw.

## Getting Started

1. Make sure [Flutter](https://docs.flutter.dev/get-started/install) is installed.
2. Clone the repo:
   ```bash
   git clone https://github.com/a7medtahoun/XO_Game.git
   cd XO_Game
   ```
3. Install the dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app on a connected device or emulator:
   ```bash
   flutter run
   ```

## Project Structure

```
lib/        # app source code (screens and widgets)
assets/     # fonts and images
screenshots/ # screenshots used in this README
```

## Author

**Ahmed Tahoun**
GitHub: [@a7medtahoun](https://github.com/a7medtahoun)

## Acknowledgments

Thanks to the National Telecommunication Institute (NTI) and instructor Youssef Hadwa for the training and for the task that started this project.
