import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/todo_model.dart';

class TodoCubit extends Cubit<List<TodoModel>> {
  TodoCubit() : super([]);

  void addTodo(String title) {
    if (title.isEmpty) return; // Prevent empty tasks
    final newTask = TodoModel(taskName: title, isCompleted: false);
    emit([...state, newTask]);
  }

  void toggleComplete(int index) {
    final updatedList = List<TodoModel>.from(state);
    updatedList[index] = TodoModel(
      taskName: updatedList[index].taskName,
      isCompleted: !updatedList[index].isCompleted,
    );
    emit(updatedList);
  }

  void deleteTodo(int index) {
    final updatedList = List<TodoModel>.from(state)..removeAt(index);
    emit(updatedList);
  }
}
