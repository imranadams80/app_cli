//Tests Unitaires
import 'package:task_cli/models/task.dart';
import 'package:task_cli/repositories/repository.dart';

class FakeRepository implements Repository<Task> {
  final Map<String, Task> _items = {};

  @override
  Future<List<Task>> getAll() async => _items.values.toList();

  @override
  Future<Task?> getById(String id) async => _items[id];

  @override
  Future<void> save(Task item) async {
    _items[item.id] = item;
  }

  @override
  Future<void> delete(String id) async {
    _items.remove(id);
  }
}
