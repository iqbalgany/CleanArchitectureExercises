import 'package:clean_architecture_exercises/domain/repository/todo_repo.dart';
import 'package:clean_architecture_exercises/presentation/cubit/todo_cubit.dart';
import 'package:clean_architecture_exercises/presentation/pages/todo_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoPage extends StatelessWidget {
  final TodoRepo todoRepo;
  const TodoPage({super.key, required this.todoRepo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => TodoCubit(todoRepo),
        child: TodoView(),
      ),
    );
  }
}
