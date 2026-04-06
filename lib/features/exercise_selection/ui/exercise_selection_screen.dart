import 'package:flutter/material.dart';

class ExerciseSelectionScreen extends StatelessWidget {
  const ExerciseSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D9FA9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1D9FA9),
        elevation: 0,
        title: const Text(
          "Exercise Selection",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Select an exercise',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 30),

            // Squats Button
            InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                '/tutorial',
                arguments: 'Squats',
              ),
              borderRadius: BorderRadius.circular(10),
              splashColor: Colors.tealAccent.withOpacity(0.3),
              child: Container(
                margin:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/squats.jpg',
                      height: 50,
                      width: 50,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      "Squats",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),

            // Pushups Button
            InkWell(
              onTap: () => Navigator.pushNamed(
                context,
                '/tutorial',
                arguments: 'Pushups',
              ),
              borderRadius: BorderRadius.circular(10),
              splashColor: Colors.tealAccent.withOpacity(0.3),
              child: Container(
                margin:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Image.asset(
                      'assets/push.jpg',
                      height: 50,
                      width: 50,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 20),
                    const Text(
                      "Pushups",
                      style: TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w500),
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
}
