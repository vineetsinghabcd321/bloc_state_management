import 'package:bloc_tutorial/bloc/todo/to_do_bloc.dart';
import 'package:bloc_tutorial/bloc/todo/to_do_event.dart';
import 'package:bloc_tutorial/bloc/todo/to_do_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ToDoScreen extends StatefulWidget {
  const ToDoScreen({super.key});

  @override
  State<ToDoScreen> createState() => _ToDoScreenState();
}

class _ToDoScreenState extends State<ToDoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ToDo App")),
      body: BlocBuilder<ToDoBloc, ToDoState>(
        builder: (context, state) {
          /*  if(state.todoList.isEmpty) {
            return Center(child: Text("No ToDo Found"),)
          } */
          return ListView.builder(
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text(state.todoList[index]),
                trailing: IconButton(
                  onPressed: () {
                    context.read<ToDoBloc>().add(
                      RemoveToDoEvent(task: state.todoList[index]),
                    );
                  },
                  icon: Icon(Icons.delete),
                ),
              );
            },
            itemCount: state.todoList.length,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          for (int i = 0; i < 10; i++) {
            context.read<ToDoBloc>().add(AddToDoEvent(task: 'task$i'));
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
