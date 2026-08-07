/// Exception de base pour l'application, Exceptions personnalisées pour la gestion des erreurs liées aux tâches.
class TaskCliException implements Exception {
  final String message;

  TaskCliException(this.message);

 @override
 String toString() => 'TaskCliException: $message';
}

/// Levée lorsque les données sont invalides ou manquantes
class EmptyTitleException extends TaskCliException {
  EmptyTitleException() : super('Le titre de la tâche ne peut pas être vide.');
}


/// levée lorsqu'une tache est introuvable
class TaskNotFoundException extends TaskCliException {
  TaskNotFoundException(String id) : super('Tâche avec l\'ID "$id" introuvable.');
}

class InvalidPriorityException extends TaskCliException {
  InvalidPriorityException(String priority)
      : super('Priorité invalide "$priority". Valeurs acceptées : low, medium, high.');
}

class InvalidDateFormatException extends TaskCliException {
  InvalidDateFormatException(String date)
      : super('Format de date invalide "$date". Format attendu : YYYY-MM-DD.');
}