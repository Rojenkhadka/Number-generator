import 'package:material_ui/material_ui.dart';

class NumberButton extends StatelessWidget {
  final int number;
  final Color color;
  final VoidCallback onPressed;
  final bool gameOver;

  const NumberButton({
    super.key,
    required this.number,
    required this.color,
    required this.onPressed,
    required this.gameOver,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 130,

      child: ElevatedButton(
        onPressed: gameOver
            ? null
            : () {
                onPressed();
              },

        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        child: Text(
          "$number",
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
