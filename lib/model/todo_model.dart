
import 'package:isar_community/isar.dart';
part 'todo_model.g.dart';


@collection
class Todo {
  Id id = Isar.autoIncrement;
  
  late String title;
  bool isDone = false;
  
  
 }