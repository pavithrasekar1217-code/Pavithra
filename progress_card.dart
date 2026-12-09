import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final int completed;
  final int goal;

  const ProgressCard({super.key, required this.completed, required this.goal});

  @override
  Widget build(BuildContext context) {
    final double progress = goal == 0 ? 0 : completed / goal;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('Weekly Goal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            SizedBox(
              height: 120,
              width: 120,
              child: CircularProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                strokeWidth: 12,
                backgroundColor: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),
            Text('$completed / $goal Workouts Completed'),
          ],
        ),
      ),
    );
  }
}
