//Héritage et fonctionnalités supplémentaires pour représenter une tâche urgente

import 'task.dart';

class UrgentTask extends Task {
  final int warningDays;

  UrgentTask({
    required super.id,
    required super.title,
    required super.priority,
    super.dueDate,
    super.isCompleted,
    this.warningDays = 2,
  });

  bool get isNearDeadline {
    if (dueDate == null) return false;
    final now = DateTime.now();
    final difference = dueDate!.difference(now).inDays;
    return difference >= 0 && difference <= warningDays;
  }

  @override
  String describe() {
    final status = isCompleted ? '[✓]' : '[ ]';
    final warning = isNearDeadline ? ' ⚠️ URGENT' : '';
    final dateStr = dueDate != null ? ' (Échéance: ${dueDate!.toLocal().toString().split(' ')[0]})' : '';
    return '$status $title | Priorité: ${priority.name.toUpperCase()}$dateStr$warning';
  }

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json['warningDays'] = warningDays;
    return json;
  }

  factory UrgentTask.fromJson(Map<String, dynamic> json) {
    return UrgentTask(
      id: json['id'] as String,
      title: json['title'] as String,
      priority: Task.parsePriority(json['priority'] as String),
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate'] as String) : null,
      isCompleted: json['isCompleted'] as bool? ?? false,
      warningDays: json['warningDays'] as int? ?? 2,
    );
  }
}
