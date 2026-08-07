
//Héritage de la classe Task pour représenter une tâche de base avec des fonctionnalités supplémentaires
import 'task.dart';

class BasicTask extends Task {
  BasicTask({
    required super.id,
    required super.title,
    required super.priority,
    super.dueDate,
    super.isCompleted,
  });

  @override
  String describe() {
    final status = isCompleted ? '[✓]' : '[ ]';
    final dateStr = dueDate != null ? ' (Échéance: ${dueDate!.toLocal().toString().split(' ')[0]})' : '';
    return '$status $title | Priorité: ${priority.name.toUpperCase()}$dateStr';
  }

  factory BasicTask.fromJson(Map<String, dynamic> json) {
    return BasicTask(
      id: json['id'] as String,
      title: json['title'] as String,
      priority: Task.parsePriority(json['priority'] as String),
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate'] as String) : null,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}
