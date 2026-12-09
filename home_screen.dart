import 'package:flutter/material.dart';
import '../widgets/summary_card.dart';
import '../widgets/progress_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FitPulse', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [Icon(Icons.notifications_none), SizedBox(width: 15)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hello, Pavithra! 👋', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Ready for your fitness journey?'),
            const SizedBox(height: 25),
            const Text('Your Weekly Summary', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            const Row(
              children: [
                Expanded(child: SummaryCard(title: 'Workouts', value: '5', icon: Icons.fitness_center)),
                SizedBox(width: 8),
                Expanded(child: SummaryCard(title: 'Minutes', value: '120', icon: Icons.timer)),
                SizedBox(width: 8),
                Expanded(child: SummaryCard(title: 'Streak', value: '3', icon: Icons.local_fire_department)),
              ],
            ),
            const SizedBox(height: 25),
            const ProgressCard(completed: 3, goal: 5),
            const SizedBox(height: 20),
            const Text('Stay Healthy! 💪', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Small steps every day lead to big results.'),
          ],
        ),
      ),
    );
  }
}
