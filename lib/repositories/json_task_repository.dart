// Persistance des tâches dans un fichier JSON
import 'dart:convert';
import 'dart:io';
import '../models/task.dart';
import '../models/basic_task.dart';
import '../models/urgent_task.dart';
import 'repository.dart';

class JsonTaskRepository implements Repository<Task> {
  final String filePath;

  JsonTaskRepository([this.filePath = 'tasks.json']);

  Future<File> get _file async {
    final file = File(filePath);
    if (!await file.exists()) {
      await file.writeAsString('[]');
    }
    return file;
  }

  @override
  Future<List<Task>> getAll() async {
    try {
      final file = await _file;
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);

      return jsonList.map((json) {
        final type = json['type'] as String?;
        if (type == 'UrgentTask') {
          return UrgentTask.fromJson(json as Map<String, dynamic>);
        }
        return BasicTask.fromJson(json as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<Task?> getById(String id) async {
    final tasks = await getAll();
    try {
      return tasks.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> save(Task item) async {
    final tasks = await getAll();
    final index = tasks.indexWhere((t) => t.id == item.id);

    if (index >= 0) {
      tasks[index] = item;
    } else {
      tasks.add(item);
    }

    await _writeAll(tasks);
  }

  @override
  Future<void> delete(String id) async {
    final tasks = await getAll();
    tasks.removeWhere((t) => t.id == id);
    await _writeAll(tasks);
  }

  Future<void> _writeAll(List<Task> tasks) async {
    final file = await _file;
    final jsonList = tasks.map((t) => t.toJson()).toList();
    await file.writeAsString(jsonEncode(jsonList));
  }
}
