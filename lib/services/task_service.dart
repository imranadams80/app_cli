//Couche service pour la gestion des taches
import 'dart:math';
import '../models/task.dart';
import '../models/basic_task.dart';
import '../models/urgent_task.dart';
import '../repositories/repository.dart';
import '../exceptions/task_exceptions.dart';

class TaskService {
  final Repository<Task> _repository;

  TaskService(this._repository);

  String _generateId() {
    final random = Random();
    return random.nextInt(900000).toString();
  }

  Future<Task> addTask({
    required String title,
    required String priorityStr,
    String? dueDateStr,
    bool isUrgent = false,
  }) async {
    if (title.trim().isEmpty) {
      throw EmptyTitleException();
    }

    Priority priority;
    try {
      priority = Task.parsePriority(priorityStr);
    } catch (_) {
      throw InvalidPriorityException(priorityStr);
    }

    DateTime? dueDate;
    if (dueDateStr != null && dueDateStr.isNotEmpty) {
      try {
        dueDate = DateTime.parse(dueDateStr);
      } catch (_) {
        throw InvalidDateFormatException(dueDateStr);
      }
    }

    final id = _generateId();
    final Task task = isUrgent
        ? UrgentTask(id: id, title: title, priority: priority, dueDate: dueDate)
        : BasicTask(id: id, title: title, priority: priority, dueDate: dueDate);

    await _repository.save(task);
    return task;
  }

  Future<List<Task>> listTasks({String sortBy = 'priority'}) async {
    final tasks = await _repository.getAll();

    if (sortBy == 'priority') {
      tasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    } else if (sortBy == 'date') {
      tasks.sort((a, b) {
        if (a.dueDate == null) return 1;
        if (b.dueDate == null) return -1;
        return a.dueDate!.compareTo(b.dueDate!);
      });
    }

    return tasks;
  }

  Future<void> markCompleted(String id) async {
    final task = await _repository.getById(id);
    if (task == null) {
      throw TaskNotFoundException(id);
    }
    task.isCompleted = true;
    await _repository.save(task);
  }

  Future<void> deleteTask(String id) async {
    final task = await _repository.getById(id);
    if (task == null) {
      throw TaskNotFoundException(id);
    }
    await _repository.delete(id);
  }
}