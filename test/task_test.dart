import 'package:test/test.dart';
import 'package:task_cli/models/basic_task.dart';
import 'package:task_cli/models/urgent_task.dart';
import 'package:task_cli/models/task.dart';

void main() {
  group('Tests Modèles Task', () {
    test('BasicTask décrit correctement l\'état', () {
      final task = BasicTask(id: '1', title: 'Acheter du pain', priority: Priority.medium);
      expect(task.describe(), contains('[ ] Acheter du pain'));
    });

    test('UrgentTask active l\'avertissement pour une date proche', () {
      final nearFuture = DateTime.now().add(const Duration(days: 1));
      final task = UrgentTask(id: '2', title: 'Payer factures', priority: Priority.high, dueDate: nearFuture);
      expect(task.isNearDeadline, isTrue);
      expect(task.describe(), contains('⚠️ URGENT'));
    });

    test('Sérialisation et désérialisation JSON en BasicTask', () {
      final task = BasicTask(id: '3', title: 'Test JSON', priority: Priority.low);
      final json = task.toJson();
      final restored = BasicTask.fromJson(json);

      expect(restored.id, equals(task.id));
      expect(restored.title, equals(task.title));
      expect(restored.priority, equals(task.priority));
    });
  });
}
