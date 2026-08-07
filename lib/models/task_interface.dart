// Interface representant une entité planifiable.
abstract class ISchedulable {
 
  DateTime? get dueDate;
  bool isOverdue();
}