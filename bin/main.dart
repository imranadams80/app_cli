import 'package:task_cli/cli/cli_app.dart';
import 'package:task_cli/repositories/json_task_repository.dart';
import 'package:task_cli/services/task_service.dart';

void main(List<String> args) async {
  final repository = JsonTaskRepository('tasks.json');
  final service = TaskService(repository);
  final app = CliApp(service);

  await app.run(args);
}

