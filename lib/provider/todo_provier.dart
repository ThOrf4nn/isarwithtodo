import 'package:flutter/widgets.dart';
import 'package:isar_community/isar.dart';
import 'package:isarwithtodo/model/todo_model.dart';

class TodoService with ChangeNotifier{
  final Isar isar;
  TodoService(this.isar);
  final List<Todo> _todos = []; 
  List<Todo> get todos => _todos;

  
  Future<void> loadTodo() async{
    final data = await isar.todos.where().findAll();
    todos
      ..clear()
      ..addAll(data);

    notifyListeners();
  }

  
  Future<void> addTodo(String title) async {
    final todo = Todo()
    ..title = title 
    ..isDone = false ;
    await isar.writeTxn(() async{
      await isar.todos.put(todo);
    });
    await loadTodo();
  }
  Future<void> toggle(Todo todo) async {
    todo.isDone =  !todo.isDone ;
    await isar.writeTxn(() async{
      await isar.todos.put(todo);
    });
    await loadTodo();
  }
  Future<void> delete(Todo todo) async{
    if (todo.isDone) {
      await isar.writeTxn(() async {
        await isar.todos.delete(todo.id);
      });
    }
    await loadTodo();
  }
  Future<void> deleteCompleted() async {
  final ids = await isar.todos
      .filter()
      .isDoneEqualTo(true)
      .idProperty()
      .findAll();

  await isar.writeTxn(() async {
    await isar.todos.deleteAll(ids);
  });
  await loadTodo();
}
  
  
 
}