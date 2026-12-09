import '../models/workout.dart';

class WorkoutService {
  static List<Workout> getWorkouts() {
    return const [
      Workout(name: 'Morning Yoga', category: 'Flexibility', durationMinutes: 20, isDone: true),
      Workout(name: 'Running', category: 'Cardio', durationMinutes: 30, isDone: true),
      Workout(name: 'Push Ups', category: 'Strength', durationMinutes: 15, isDone: false),
      Workout(name: 'Cycling', category: 'Cardio', durationMinutes: 25, isDone: false),
      Workout(name: 'Meditation', category: 'Relaxation', durationMinutes: 10, isDone: false),
      Workout(name: 'Walking', category: 'Cardio', durationMinutes: 20, isDone: false),
    ];
  }
}
