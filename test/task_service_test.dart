import 'package:test/test.dart';
import 'package:task_cli/services/task_service.dart';
import 'package:task_cli/exceptions/task_exceptions.dart';
import 'fake_repository.dart';

void main() {
  group('Tests TaskService', () {
    late TaskService service;
    late FakeRepository repo;

    setUp(() {
      repo = FakeRepository();
      service = TaskService(repo);
    });

    test('Lève une exception si le titre est vide', () {
      expect(
        () => service.addTask(title: '  ', priorityStr: 'medium'),
        throwsA(isA<EmptyTitleException>()),
      );
    });

    test('Lève une exception si la priorité est invalide', () {
      expect(
        () => service.addTask(title: 'Faire du sport', priorityStr: 'ultra-high'),
        throwsA(isA<InvalidPriorityException>()),
      );
    });

    test('Ajoute et retrouve une tâche correctement', () async {
      final task = await service.addTask(title: 'Apprendre Dart', priorityStr: 'high');
      final list = await service.listTasks();

      expect(list.length, equals(1));
      expect(list.first.id, equals(task.id));
    });

    test('Marque une tâche comme terminée', () async {
      final task = await service.addTask(title: 'Nettoyer le bureau', priorityStr: 'low');
      await service.markCompleted(task.id);

      final updatedTask = await repo.getById(task.id);
      expect(updatedTask?.isCompleted, isTrue);
    });

    test('Supprime une tâche existante', () async {
      final task = await service.addTask(title: 'Supprimer moi', priorityStr: 'low');
      await service.deleteTask(task.id);

      final list = await service.listTasks();
      expect(list.isEmpty, isTrue);
    });
  });
}
