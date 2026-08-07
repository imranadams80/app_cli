import '../services/task_service.dart';
import '../exceptions/task_exceptions.dart';

class CliApp {
  final TaskService _service;

  CliApp(this._service);

  Future<void> run(List<String> args) async {
    if (args.isEmpty) {
      _printHelp();
      return;
    }

    final command = args[0].toLowerCase();

    try {
      switch (command) {
        case 'add':
          await _handleAdd(args.sublist(1));
          break;
        case 'list':
          await _handleList(args.sublist(1));
          break;
        case 'done':
          await _handleDone(args.sublist(1));
          break;
        case 'delete':
          await _handleDelete(args.sublist(1));
          break;
        default:
          print('Commande inconnue : $command');
          _printHelp();
      }
    } on TaskCliException catch (e) {
      print('Erreur : ${e.message}');
    } catch (e) {
      print('Erreur inattendue : $e');
    }
  }

  Future<void> _handleAdd(List<String> args) async {
    if (args.isEmpty) {
      print('Usage : add <titre> [--priority low|medium|high] [--due YYYY-MM-DD] [--urgent]');
      return;
    }

    String title = args[0];
    String priority = 'medium';
    String? dueDate;
    bool isUrgent = false;

    for (int i = 1; i < args.length; i++) {
      if (args[i] == '--priority' && i + 1 < args.length) {
        priority = args[i + 1];
        i++;
      } else if (args[i] == '--due' && i + 1 < args.length) {
        dueDate = args[i + 1];
        i++;
      } else if (args[i] == '--urgent') {
        isUrgent = true;
      }
    }

    final task = await _service.addTask(
      title: title,
      priorityStr: priority,
      dueDateStr: dueDate,
      isUrgent: isUrgent,
    );

    print('Tâche ajoutée avec succès ! (ID: ${task.id})');
  }

  Future<void> _handleList(List<String> args) async {
    String sortBy = 'priority';
    if (args.contains('--sort-date')) {
      sortBy = 'date';
    }

    final tasks = await _service.listTasks(sortBy: sortBy);
    if (tasks.isEmpty) {
      print('Aucune tâche enregistrée.');
      return;
    }

    print('\n--- LISTE DES TÂCHES ---');
    for (var task in tasks) {
      print('[ID: ${task.id}] ${task.describe()}');
    }
  }

  Future<void> _handleDone(List<String> args) async {
    if (args.isEmpty) {
      print('Usage : done <id>');
      return;
    }
    await _service.markCompleted(args[0]);
    print('Tâche ${args[0]} marquée comme terminée.');
  }

  Future<void> _handleDelete(List<String> args) async {
    if (args.isEmpty) {
      print('Usage : delete <id>');
      return;
    }
    await _service.deleteTask(args[0]);
    print('Tâche ${args[0]} supprimée.');
  }

  void _printHelp() {
    print('''
Usage : dart run bin/main.dart <command> [options]

Commandes disponibles :
  add <titre> [--priority low|medium|high] [--due YYYY-MM-DD] [--urgent]
  list [--sort-date]
  done <id>
  delete <id>
''');
  }
}
