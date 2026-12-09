import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() => _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {
  final Random random = Random();

  //variables
  int leftNumber = 0;
  int rightNumber = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 0;

  bool gameOver = false;

  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;

    do {
      rightNumber = random.nextInt(100) + 1;
    } while (leftNumber == rightNumber);
  }

  // check user's selected number
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    setState(() {
      round++;

      int largeNumber = max(leftNumber, rightNumber);

      // check answer
      if (selectedNumber == largeNumber) {
        correct++;
      } else {
        incorrect++;
      }

      if (round == 10) {
        gameOver = true;
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 0;
      gameOver = false;

      generateNumbers();
    });
  }

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Number Generator",
          style: TextStyle(fontWeight: .bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(20),

          child: Column(
            mainAxisAlignment: .center,
            children: [
              // Round counter
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.deepPurple,
                child: Text(
                  "$round/10",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: .bold,
                  ),
                ),
              ),
              const SizedBox(height: 35),

              // Number buttons
              Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  numberButton(leftNumber, Colors.deepPurple),

                  numberButton(rightNumber, Colors.orange),
                ],
              ),

              const SizedBox(height: 40),

              // correct score
              Text(
                "Correct : $correct",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: .w600,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                "Incorrect : $incorrect",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: .w600,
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
                      ? "You Lose"
                      : "Its a Draw!",
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: .bold,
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

  Widget numberButton(int number, Color color) {
    return SizedBox(
      width: 120,
      height: 130,

      child: ElevatedButton(
        onPressed: gameOver
            ? null
            : () {
                checkAnswer(number);
              },

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(15),
          ),
        ),
        child: Text(
          "$number",
          style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
