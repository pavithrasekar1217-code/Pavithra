import 'package:flutter/material.dart';
import '../models/workout.dart';

class WorkoutCard extends StatelessWidget {
  final Workout workout;

  const WorkoutCard({super.key, required this.workout});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFEDE7F6),
          child: Icon(Icons.fitness_center, color: Colors.deepPurple),
        ),
        title: Text(workout.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${workout.category} • ${workout.durationMinutes} minutes'),
        trailing: Icon(
          workout.isDone ? Icons.check_circle : Icons.circle_outlined,
          color: workout.isDone ? Colors.green : Colors.grey,
        ),
      ),
    );
  }
}
