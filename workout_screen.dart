import 'package:flutter/material.dart';
import '../services/workout_service.dart';
import '../widgets/workout_card.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final workouts = WorkoutService.getWorkouts();

    return Scaffold(
      appBar: AppBar(title: const Text('My Workouts', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: workouts.length,
        itemBuilder: (context, index) => WorkoutCard(workout: workouts[index]),
      ),
    );
  }
}
