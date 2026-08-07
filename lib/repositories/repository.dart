// Interface generique pour un depot de données.
import '../models/identifiable.dart';

abstract class Repository<T extends Identifiable> {
  Future<List<T>> getAll();
  Future<T?> getById(String id);
  Future<void> save(T item);
  Future<void> delete(String id);
}
