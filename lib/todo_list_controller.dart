import 'package:flutter/material.dart';
import 'package:live_class_app/todo.dart';

class TodoListController extends ChangeNotifier {
  final List<Todo> _todoList = [];

  List<Todo> get todoList => _todoList;

  void addTodo(Todo todo) {
    _todoList.add(todo);
    notifyListeners();
  }

  void changeStatus(int id) {
    // _todoList.firstWhere((e) => e.id == id).changeStatus();
    // notifyListeners();
    for (Todo todo in _todoList) {
      if (todo.id == id) {
        todo.changeStatus();
        notifyListeners();
      }
    }
  }
}
