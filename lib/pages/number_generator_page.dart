import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../widgets/number_button_widget.dart';

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() => _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {
  // Random object
  final Random random = Random();

  // Variables
  int leftNumber = 0;
  int rightNumber = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 0;

  bool gameOver = false;

  // Generate random numbers
  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;

    do {
      rightNumber = random.nextInt(100) + 1;
    } while (leftNumber == rightNumber);
  }

  // Check user's answer
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    setState(() {
      round++;

      int largerNumber = max(leftNumber, rightNumber);

      if (selectedNumber == largerNumber) {
        correct++;
      } else {
        incorrect++;
      }

      // Check 10 rounds
      if (round == 10) {
        gameOver = true;
      } else {
        generateNumbers();
      }
    });
  }

  // Reset game
  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 0;
      gameOver = false;

      generateNumbers();
    });
  }

  // Initialize random numbers
  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // AppBar
      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Round counter
              Text(
                "Round: $round / 10",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 35),

              // Number buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Left number
                  NumberButton(
                    number: leftNumber,
                    color: Colors.blue,
                    gameOver: gameOver,
                    onPressed: () {
                      checkAnswer(leftNumber);
                    },
                  ),

                  // Right number
                  NumberButton(
                    number: rightNumber,
                    color: Colors.orange,
                    gameOver: gameOver,
                    onPressed: () {
                      checkAnswer(rightNumber);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Result heading
              const Text(
                "Result",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // Correct score
              Text(
                "Correct : $correct",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 15),

              // Incorrect score
              Text(
                "Incorrect : $incorrect",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 35),

              // Final result
              if (gameOver)
                Text(
                  correct > incorrect
                      ? "You Win!"
                      : correct < incorrect
                      ? "You Lose!"
                      : "It's a Draw!",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                )
              else
                const Text(
                  "Choose the larger number",
                  style: TextStyle(fontSize: 17, color: Colors.black54),
                ),

              const SizedBox(height: 30),

              // Reset button
              ElevatedButton.icon(
                onPressed: resetGame,
                icon: const Icon(Icons.refresh),
                label: const Text("Reset", style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
