import 'package:flutter/material.dart';
import '../widgets/progress_card.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Progress')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ProgressCard(completed: 3, goal: 5),
            SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: Icon(Icons.timer),
                title: Text('Total Workout Minutes'),
                trailing: Text('120 min'),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.local_fire_department),
                title: Text('Current Streak'),
                trailing: Text('3 Days'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
