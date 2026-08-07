
//Classe abstraite représentant une tâche avec des propriétés et des méthodes communes.
import 'identifiable.dart';
import 'json_serializable.dart';

enum Priority { low, medium, high }

abstract class Task implements Identifiable, JsonSerializable {
  @override
  final String id;
  String title;
  Priority priority;
  DateTime? dueDate;
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.priority,
    this.dueDate,
    this.isCompleted = false,
  });

  String describe();

  @override
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': runtimeType.toString(),
      'title': title,
      'priority': priority.name,
      'dueDate': dueDate?.toIso8601String(),
      'isCompleted': isCompleted,
    };
  }

  static Priority parsePriority(String value) {
    switch (value.toLowerCase()) {
      case 'low':
        return Priority.low;
      case 'medium':
        return Priority.medium;
      case 'high':
        return Priority.high;
      default:
        throw Exception('Priorité invalide');
    }
  }
}

  