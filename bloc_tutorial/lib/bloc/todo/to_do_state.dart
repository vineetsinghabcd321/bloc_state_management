import 'package:equatable/equatable.dart';

class ToDoState extends Equatable {
  final List<String> todoList;
  const ToDoState({this.todoList = const []});

  //existing state ki copy create karna with updated values.
  ToDoState copyWith({List<String>? todoList}) {
    return ToDoState(todoList: todoList ?? this.todoList);
  }

  @override
  List<Object?> get props => [todoList];
}
